package com.linguist.profile;

import java.net.URI;

import jakarta.validation.Valid;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PatchMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.linguist.auth.CurrentUser;
import com.linguist.profile.ProfileDtos.AddLanguageRequest;
import com.linguist.profile.ProfileDtos.LanguageView;
import com.linguist.profile.ProfileDtos.MeResponse;
import com.linguist.profile.ProfileDtos.Options;
import com.linguist.profile.ProfileDtos.ProfileRequest;
import com.linguist.profile.ProfileDtos.ProfileView;
import com.linguist.profile.ProfileDtos.TapSharingRequest;
import com.linguist.profile.ProfileDtos.UpdateLanguageRequest;

/** The signed-in learner. Every endpoint needs a Supabase access token. */
@RestController
@RequestMapping("/api/me")
class MeController {

    private final ProfileService service;

    MeController(ProfileService service) {
        this.service = service;
    }

    /** User, profile (null before onboarding) and target languages, the current one first. */
    @GetMapping
    MeResponse me(CurrentUser user) {
        return service.me(user);
    }

    @PutMapping("/profile")
    ProfileView saveProfile(CurrentUser user, @Valid @RequestBody ProfileRequest request) {
        return service.saveProfile(user, request);
    }

    /** Turns recording of looked-up words and sentences seen on or off. Off also deletes what was recorded. */
    @PutMapping("/tap-sharing")
    ProfileView setTapSharing(CurrentUser user, @Valid @RequestBody TapSharingRequest request) {
        return service.setTapSharing(user, request.enabled());
    }

    @PostMapping("/languages")
    ResponseEntity<LanguageView> addLanguage(CurrentUser user, @Valid @RequestBody AddLanguageRequest request) {
        LanguageView added = service.addLanguage(user, request);
        return ResponseEntity.created(URI.create("/api/me/languages/" + added.id())).body(added);
    }

    @PatchMapping("/languages/{id}")
    LanguageView updateLanguage(CurrentUser user, @PathVariable long id,
                                @Valid @RequestBody UpdateLanguageRequest request) {
        return service.updateLanguage(user, id, request);
    }

    /** Switches to one of the learner's languages; GET /api/me then lists it first. */
    @PostMapping("/languages/{id}/select")
    LanguageView selectLanguage(CurrentUser user, @PathVariable long id) {
        return service.selectLanguage(user, id);
    }

    @GetMapping("/options")
    Options options() {
        return service.options();
    }
}
