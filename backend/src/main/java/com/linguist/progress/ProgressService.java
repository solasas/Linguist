package com.linguist.progress;

import java.time.Instant;
import java.time.LocalDate;
import java.time.ZoneOffset;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.UUID;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.linguist.config.InvalidRequestException;
import com.linguist.config.LinguistProperties;
import com.linguist.config.ResourceNotFoundException;
import com.linguist.profile.ProfileService;
import com.linguist.progress.ProgressDtos.DayCount;
import com.linguist.progress.ProgressDtos.DayMinutes;
import com.linguist.progress.ProgressDtos.ProgressView;
import com.linguist.progress.ProgressDtos.SessionView;
import com.linguist.progress.ProgressDtos.WeakArea;

/** Progress figures (SQL in ProgressRepository, streak in StreakCalculator) and learning sessions. */
@Service
public class ProgressService {

    static final int CHART_DAYS = 14;
    static final int WEEK_DAYS = 7;
    static final int MAX_OFFSET_MINUTES = 14 * 60;

    private final ProgressRepository progress;
    private final LearningSessionRepository sessions;
    private final ProfileService profiles;
    private final LinguistProperties properties;

    public ProgressService(ProgressRepository progress, LearningSessionRepository sessions, ProfileService profiles,
                           LinguistProperties properties) {
        this.progress = progress;
        this.sessions = sessions;
        this.profiles = profiles;
        this.properties = properties;
    }

    /** lang: a target language; tzOffsetMinutes: the app's UTC offset (e.g. 330 for India), for local days. */
    @Transactional(readOnly = true)
    public ProgressView progress(UUID userId, String lang, int tzOffsetMinutes) {
        List<String> targets = properties.languages().target();
        if (lang == null || !targets.contains(lang)) {
            throw new InvalidRequestException("lang must be one of " + targets + ", got: " + lang);
        }
        if (Math.abs(tzOffsetMinutes) > MAX_OFFSET_MINUTES) {
            throw new InvalidRequestException("tzOffsetMinutes must be between -840 and 840");
        }
        LocalDate today = LocalDate.ofInstant(Instant.now(), ZoneOffset.ofTotalSeconds(tzOffsetMinutes * 60));
        Set<LocalDate> active = progress.activeDays(userId, tzOffsetMinutes);
        var words = progress.words(userId, lang, Instant.now());
        var lessons = progress.lessonsLast7Days(userId, lang);
        var level = profiles.readingPreferences(userId, lang).level();

        Map<LocalDate, Integer> perDay = progress.articlesPerDay(userId, lang, tzOffsetMinutes);
        List<DayCount> chart = new ArrayList<>();
        for (int i = CHART_DAYS - 1; i >= 0; i--) {
            LocalDate day = today.minusDays(i);
            chart.add(new DayCount(day, perDay.getOrDefault(day, 0)));
        }
        Map<LocalDate, Integer> minutes = progress.minutesPerDay(userId, tzOffsetMinutes);
        List<DayMinutes> week = new ArrayList<>();
        for (int i = WEEK_DAYS - 1; i >= 0; i--) {
            LocalDate day = today.minusDays(i);
            week.add(new DayMinutes(day, minutes.getOrDefault(day, 0), active.contains(day)));
        }
        return new ProgressView(lang, level == null ? null : level.name(), ProgressDtos.SELF_REPORTED,
                StreakCalculator.streak(active, today), active.contains(today),
                progress.todayMinutes(userId, tzOffsetMinutes), profiles.dailyGoalMinutes(userId).orElse(null),
                words.saved(), words.mastered(), words.due(), lessons.completed(), lessons.averageScore(),
                progress.topMistakes(userId, lang).stream().map(m -> new WeakArea(m.category(), m.count())).toList(),
                chart, week);
    }

    @Transactional
    public SessionView start(UUID userId, LearningSession.Kind kind) {
        return view(sessions.saveAndFlush(new LearningSession(userId, kind, Instant.now())));
    }

    /** Ends the session (again: no change). 404 for another learner's session. */
    @Transactional
    public SessionView end(UUID userId, long id) {
        LearningSession session = sessions.findByIdAndUserId(id, userId)
                .orElseThrow(() -> new ResourceNotFoundException("Session " + id + " not found"));
        session.end(Instant.now());
        return view(sessions.saveAndFlush(session));
    }

    private static SessionView view(LearningSession s) {
        return new SessionView(s.getId(), s.getKind().name(), s.getStartedAt(), s.getEndedAt());
    }
}
