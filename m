Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796182396;
	b=omOfZrg2ryXUhJjS+CxYXDz/6U35+N7nyWl5HzyPvXqS/OvTVyfyb8d+th4muxsOJzLC
	 Nx+vvmzypOL/USO2U6APHmydsqO20v+FVPMr1wAJksSFk4BVXA9ZtL9goJq63UpvE+w3u
	 nvQ7g4iYxWvOtV9nPE1Y+bhisM79cbptak849QFfSjT2Sve8EWfubSOaDzwK8vYs8+Exr
	 dKnixkzlcvIeva+8FnHPGwEDYLa3y3HlCMnu04R7f5Gbilth0zw96C1Gsm43b0na9Li4x
	 +EEwWxu0Wy6pO91tCGCIPuEAqSXZ8WTlt3pa2/HZoIccpVHCFB4XwaCP0UPaUvyhJYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796182396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Wc3YuHDtM5SljpMh4VP3Mu8sqbiHHLVud10zVsaHv6A=;
	b=TcOO8mcbE44LGcrCXJLkh3SIPjFhDpnYB/VWk9Y0/Fu853s6fQEZA34fvwQwq1lzBN8c
	 ZVCfgBSR4bOdBxYw10eULL9GTBBJAgmLOyLPXiFMXSBq1qETG+z7zt/lSBzFwQh3z+PWA
	 vI6iLYR/AL5phPJm+S+9HayzdgVNLFYEMrm9GMibFfQzyuF3N6PNiKMW9LbIsWCsf3nE6
	 1ZMT6TYy8oj7p6n22g+iJWU2e2oWjyvXH4AmkH5ssspfklvKPxorJk5RTx6r8yYu2jdo8
	 ms8BRJEOEEX1gknINrRuTvaytsLP+piwDXwFhWa60OEivGnS+Uxhz/HqlEPD39Xyv0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=BsIK8Jls;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48553606A322
	for <phone-devel@vger.kernel.org>; Wed,  2 Dec 2026 03:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48553606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=BsIK8Jls
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso16613879a12.1
        for <phone-devel@vger.kernel.org>; Tue, 01 Dec 2026 19:33:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796182395; x=1796787195; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Wc3YuHDtM5SljpMh4VP3Mu8sqbiHHLVud10zVsaHv6A=;
        b=BsIK8JlsqXKU9q8SDbQ0qetGM9Dd7URGWQoKBP2hNw+cqh3gK6OdWNTPcBb41p32MB
         lWsMLMUiSH0GIVW1y8toShlrYtWKPkkVgsir1N3Ojj/d9YWHMjsYXiIzNs7nynVvWsFE
         pIF88sG1bjZkncsnUzZCDGfvyuCuNtEBTalHQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796182395; x=1796787195;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wc3YuHDtM5SljpMh4VP3Mu8sqbiHHLVud10zVsaHv6A=;
        b=Q9qiIDLltuimMh/BfR0GMhJD+YwrOTOe5TfYSG4+KHiD0ZipZJ09QLJixbjgTeenaE
         LNmBPi5Fc3T4CFk63t+ukzMhN2tAPAOYijWE3YSqgMykfnzBoFy9sJzUC4tBTkdSKcMz
         TlAFaGdqKnCzkHYDw+Xk6agzrcZv35+zdWKXaGDdMGM0wLq0XGxJqLMBXYIlzsoUubQs
         Y4ihXaLy3pctDoPoI11g3KVC43k/gyTkNiXRxlD3MSs+Czq7qfpozYx56hnGnIPNaJSP
         q28Zrr/MOhy7cDv0aZ6mpGoDZEAUo4tLdUyh5beT7fGUmNQ5c3MiL4bad2noC+Zyllvd
         AhHA==
X-Forwarded-Encrypted: i=1; AL+hErEPp522Y+jHqFdVXmhaaTwgQybq7Lwnd+OHz+uSL0sKmjD3B1/FskXaxB0Hxrp1UU8PlQeEeb/vGN2HYg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9lq23NpXX/ntTpiehbwK92twFr9kJBuZ6fDdSt/W6vhjhHSz8E
	F+ZxcRD+jNHAVYlpT1VKiSDFhRRGpOVmxQHsrkK07/2l2gkRO5eVFpWaPfYH3LBVFv74HLue+22
	llnADu5zO
X-Gm-Gg: AZFdTZfnHeutqhQj8O/EKQ42tTn57lgiDaxAMWt/KVMTHx/VpJ9FOU/gCaqAekINCPU
	i1eb4eAAG8Z37WRxvm5dFnGQDoU/S0zb1n8PnUA/5PKPS0UOHgl4KzA4dWnwZseFJVtsXkJxiF9
	fy6TTrq+zyBpaXRvXbL6cjXhkp2FszPjiSbCEl2caN9R1XMYxyVw7cepT4Jtwtx3+jWjg4nW1kG
	TK3VnnOKQq0qNZQwrYyw6CWDQOGFxxRwxNDsR3FVmqDKEE1jv5Dr9AafM17UeNbzT3p6kab3Wja
	gVBh5pnzDUZhuorXlv0QpOSuSTNQtnZTUBNNlqi6NHUp+pHhFqNtguZLaAcrrCQucWjQ0OoEHR4
	pa2HOY7ZHiJtcn7jNY1nfr89f5kkLek5PDC3824v+mGiMUlUPCmg/Y3UqvClkMH2Fv+dygvTy6w
	+dXseXGtwGi4Tz2Dc8VTP4TNgprxOI4fNa+nc6tiIM0gz2fpGQKL64dajmb5ZXpvSweR87fEN/o
	FWHTtF34QlZw6KW7SkkwYlgU3HGDQ8DefstFIb+NCJOpSo8gwr9phWT5E0J285xjkq9r8UktkuU
	uPrPvJvbmBP7ONUDKHfLvwicqPF0MAOgQmVJzV1mENOgXgfIYroj1s4kUjNwlMls3+A=
X-Received: by 2002:a05:6402:1e90:b0:6b5:7d7b:8e9b with SMTP id 4fb4d7f45d1cf-6ba37ebe4dbmr29609660a12.39.1796182394620;
        Tue, 01 Dec 2026 19:33:14 -0800 (PST)
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com. [209.85.221.43])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370e8ad0sm15832379a12.18.2026.12.01.19.33.13
        for <phone-devel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 19:33:14 -0800 (PST)
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso1331882f8f.1
        for <phone-devel@vger.kernel.org>; Tue, 01 Dec 2026 19:33:13 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEZACAYNwnzdzPLbiSm7px0Q9YAk8vCT4FDIlIfDHsaYkStN7YWmvo+7G4hUZ0qGrBxiDF8bkq7ARdzgA==@vger.kernel.org
X-Received: by 2002:a05:6000:258a:b0:4a5:a777:b5df with SMTP id
 ffacd0b85a97d-4aba53215femr77461037f8f.0.1796182392117; Tue, 01 Dec 2026
 19:33:12 -0800 (PST)
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126-visionox-rm69299-enable-v2-0-d4aca6d50b05@ixit.cz> <20261126-visionox-rm69299-enable-v2-1-d4aca6d50b05@ixit.cz>
In-Reply-To: <20261126-visionox-rm69299-enable-v2-1-d4aca6d50b05@ixit.cz>
From: Doug Anderson <dianders@chromium.org>
Date: Tue, 1 Dec 2026 19:33:00 -0800
X-Gmail-Original-Message-ID: <CAD=FV=UPCEp5ZredhChXckoCbopbpLFgD3kRAvfm1RdOzWqp-A@mail.gmail.com>
X-Gm-Features: Aa3M54rY8MjsYVc1pfMApwfBa3dTL1XmdAJO64geOmF_RGJsGU68F3WZ0tRhzDs
Message-ID: <CAD=FV=UPCEp5ZredhChXckoCbopbpLFgD3kRAvfm1RdOzWqp-A@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] drm/panel: visionox-rm69299: Move off/sleep DSI
 commands to disable()
To: david@ixit.cz
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Jessica Zhang <jesszhan0024@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	=?UTF-8?Q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, 
	Alexander Martinz <amartinz@shiftphones.com>, 
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Thu, Nov 26, 2026 at 11:57=E2=80=AFAM David Heidelberg via B4 Relay
<devnull+david.ixit.cz@kernel.org> wrote:
>
> From: Guido G=C3=BCnther <agx@sigxcpu.org>
>
> With prepare_prev_first set, DRM calls visionox_rm69299_unprepare()
> after the display controller timing engine has been stopped and before
> the DSI host bridge post_disable() resets the video engine. Sending the
> display-off and enter-sleep DCS commands from unprepare() therefore
> causes DSI timeouts on every screen blank/unblank on the SHIFT6mq:
>
> dmesg:
>   msm_dsi ae94000.dsi: [drm:dsi_cmds2buf_tx] *ERROR* wait for video done =
timed out
>   dsi_cmds2buf_tx: cmd dma tx failed, type=3D0x5, data0=3D0x28, len=3D4, =
ret=3D-110
>   panel-visionox-rm69299 ae94000.dsi.0: sending DCS SET_DISPLAY_OFF faile=
d: -110
>
> Move the display-off and enter-sleep DCS commands into a new disable()
> callback so they execute while the DSI link is still active, while
> keeping the power-on and initialization commands in prepare() where the
> link is in LP11 before video starts.
>
> Fixes: 4a92ef0c57df ("drm/panel: visionox-rm69299: Make use of prepare_pr=
ev_first")
> Signed-off-by: Guido G=C3=BCnther <agx@sigxcpu.org>
> [David: keep power-on and init commands in prepare() per v1 review]
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---
>  drivers/gpu/drm/panel/panel-visionox-rm69299.c | 10 +++++++++-
>  1 file changed, 9 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/panel/panel-visionox-rm69299.c b/drivers/gpu=
/drm/panel/panel-visionox-rm69299.c
> index 4309e04c35c4b..bca1004656e45 100644
> --- a/drivers/gpu/drm/panel/panel-visionox-rm69299.c
> +++ b/drivers/gpu/drm/panel/panel-visionox-rm69299.c
> @@ -184,30 +184,37 @@ static int visionox_rm69299_power_on(struct visiono=
x_rm69299 *ctx)
>  static int visionox_rm69299_power_off(struct visionox_rm69299 *ctx)
>  {
>         gpiod_set_value(ctx->reset_gpio, 0);
>
>         return regulator_bulk_disable(ARRAY_SIZE(visionox_rm69299_supplie=
s),
>                                       ctx->supplies);
>  }
>
> -static int visionox_rm69299_unprepare(struct drm_panel *panel)
> +static int visionox_rm69299_disable(struct drm_panel *panel)
>  {
>         struct visionox_rm69299 *ctx =3D panel_to_ctx(panel);
>         struct mipi_dsi_multi_context dsi_ctx =3D { .dsi =3D ctx->dsi };
>
>         ctx->dsi->mode_flags &=3D ~MIPI_DSI_MODE_LPM;
>
>         mipi_dsi_dcs_set_display_off_multi(&dsi_ctx);
>
>         /* 120ms delay required here as per DCS spec */
>         mipi_dsi_msleep(&dsi_ctx, 120);
>
>         mipi_dsi_dcs_enter_sleep_mode_multi(&dsi_ctx);
>
> +       return dsi_ctx.accum_err;

The above should be `return 0;`. The old code didn't consider it a
fatal error if mipi_dsi_dcs_set_display_off_multi() and
mipi_dsi_dcs_enter_sleep_mode_multi() failed. You shouldn't either.
The best you can do is continue on and try to power off.
