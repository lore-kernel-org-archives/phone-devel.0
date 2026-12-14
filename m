Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797290362;
	b=O+ZQOaS6D9gZHmviPI/+7Qir0ilLNw5tYQMln1r4QE7mM3JkvN/bTTe/WMQVYFC3dfiv
	 iKfybraQFgC6LrzIut6UesFCXcH08HepTPaU2PE8C/PhMJvjg54dLExu/uz1xRmxCRLrK
	 qMznEtVlrYw5OME92gBwZXYhwKI8Pv7i3+U06lDu6DkeMcoCRxjX/voMdIGuClz5OeQ7V
	 4ndrD+bO87v5GF4lc3f5DxG4MXswtq2ILGrZOHywZcIQ+MSj5GsVKEu0EBK7mVAj9hSuF
	 YmvYbYEJ4vSM3IG2Nv+pRs5XxLQBnbyOnTJXJj/JjaxZZ4t4IgMlYvylfDFJK6iFEZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8W+yF4pT1Uv5ytxy91c7WYAxTvKMZZedDodODUrhXI0=;
	b=fKD9Uxw8P8fjhybvERliepOb5ZvB4JBQoTOjmCa7TPUKgGBfYF9JjFEX3MZ77QwsOlqs
	 Vw0aoFziGYtQ43ZK/bxJESQOCiqQc/31LQSHk0bk8q89AoEU+HeNCVdUPEagcW3D+TEfd
	 huJXlC6YpEOp1whQ8MjxQc3C8fTOSN5krsY90L1B4csxTDbHeymIKXPdgTa1EWGXgX7/h
	 EBci6VoUZyiD8eiyLBuUepQRt6yJWsc+4xxfbvvGJLNOTscyWXsbZp/Spy9fymRzd0vg1
	 iLV/pPeXXmxBD8waKMRinuoXaocfigrNvVkMCT4cTggFD2FVstVVUgXsBe8D9aE3HVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=nMmtzLht;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5362D606A31D
	for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 23:19:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5362D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=nMmtzLht
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c55e785b41fso25924266b.2
        for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 15:19:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797290361; x=1797895161; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8W+yF4pT1Uv5ytxy91c7WYAxTvKMZZedDodODUrhXI0=;
        b=nMmtzLht/78HJu0kVQeiOKwLDvFB2EX1CympQd9MsLnxGbW6blwgW7OgPEf8SUo+oh
         geimTGLhuyWM5/oN191QfW4zBVC1MipU7Jpwf3STpgRR2vl81mMeJMT5+qJgxLgrGnjJ
         oTJ6JSUNr5QpXA01x+m+q2JidwvW/fppQGOo4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797290361; x=1797895161;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8W+yF4pT1Uv5ytxy91c7WYAxTvKMZZedDodODUrhXI0=;
        b=rJIsBW1mY6kpnRMX2qnIspn/HHNhv4mtK6uHFs45/m901GGMrptyAznCDGAIipZKS3
         WTgbOlEFkgGB5pXSdbBy7tD+l20o7k1HEQ6BtwEs50XFiiC8o0Jr+J9IFIGpEkXmClnP
         mOEriMpW+J/WT+v6BX+aA06LcBufAH/vuQPPwVam+KWCueXGHAqn9QdAVFXViJkGNYCZ
         dMuMnrI6a2mvpT4THIwaYTC2/1XFN2WJudJQIkuuU3CupAlQ4nUFmHNA50j0p5AU5Xqp
         9/cufRWAej+NxOElRgK0SkhV4WjLVFNFUW/eIzRF4XoBkU40vzrbiS1IJ948FAJZR98b
         wZWQ==
X-Forwarded-Encrypted: i=1; AL+hErH+JZmySTEkYqfQ/fLlO+aMVCrnx5VvyuZIbV2vjGLzrBh10YnaJnEZcHitHTsiLoIaMYfge34yMUDhzw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGpKCCtqJctNsWY8FgiJvpCTpStNz/Axx+oCZG5+7VW9dgpl17C
	zJ5SK0JhRHqBHpLCnwVUbWGR4DQH0mXh6FGiEsVpCBecshhXzJRe1lT9mh8CNI0bOHAWPmk/Eym
	EOhdrH2mE
X-Gm-Gg: AZFdTZcPjNIEtPN2RlKqA88pUlI0hSp6U4kIpbIEjwW7rQxTJKPAA6UwoSFIWrHWPun
	H4+pmZGX9jzWMs0mrg+2nD7hcgGDpQ9SonT/QkmXDIG0gBD0E/eWpKiSljKkhtYI2EskV+yQu1K
	m9PZ7JzQ4mWpYOR6JMN1GGi+Y+z03y+4BUwZfxDCZguxdtByjbMUja5keNbGzOzXRj6QPqrjbhT
	j7FdlqZAn0EjluLgKNtzKO5HOsKW+L9q2AdSsE9Hg9woyZBaU8QW8Dtt2jNscqp6TFR/HVs4NoH
	VVyYgA1Iy6izFGMxz6l/hNwuyGChmhs9ojyQdGnkuu4J9VhgDGjGePO3gbWFhPA7TUazKUVzvol
	mG1F/1tMNW5mnQ1SWmy85y8EWNVhLafZbbEBy4RPOzKwa03rdXHTAe38iHr4kDBFWD+lIwkRjdP
	kOv/IxVSL8ort+rrF8iri/Mlc9voF1ADhSvir75SFWot480cZG+f9KrxD6bd4yN/SZfNHcbw1ie
	/LoOXfvLVpELDiQIK92JwEA/EiiBy3b7HyFwQPARq8tSTt/WSMgHxuEayYvjV/ES0BrthRu/WjG
	z+MhixJeYQdNX59R3ulAFIF7BTKB6a2rtmFZU4yR7htHXXmZ+qAwYZgIqEs0p78uAubac5xiLDh
	v8M38PCHgt5FxMg==
X-Received: by 2002:a17:907:7b8c:b0:c55:e655:2b4 with SMTP id a640c23a62f3a-c564b3542d2mr35228566b.21.1797290360714;
        Mon, 14 Dec 2026 15:19:20 -0800 (PST)
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com. [209.85.221.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565104b621sm5542066b.24.2026.12.14.15.19.19
        for <phone-devel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 15:19:19 -0800 (PST)
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48e3b22e971so78543f8f.0
        for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 15:19:19 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGL0ZM8O65Dwtpx8zrLra4qmxQTtNwG68++2NYBLUmlCr1NxmspGmmpjwixOFuxRZEFVa9noDCZInVn6w==@vger.kernel.org
X-Received: by 2002:a05:6000:240b:b0:4a6:bc53:246c with SMTP id
 ffacd0b85a97d-4e9257de8b7mr305665f8f.42.1797290358786; Mon, 14 Dec 2026
 15:19:18 -0800 (PST)
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-nt36672a-prepare-prev-first-v1-1-4d9a19fa9608@minlexx.ru>
In-Reply-To: <20261214-nt36672a-prepare-prev-first-v1-1-4d9a19fa9608@minlexx.ru>
From: Doug Anderson <dianders@chromium.org>
Date: Mon, 14 Dec 2026 15:19:07 -0800
X-Gmail-Original-Message-ID: <CAD=FV=XBWkK3zJ5_Mv5WFy5tBf_wcLKzqDDXTGxcwxy1v1qtDA@mail.gmail.com>
X-Gm-Features: Aa3M54r47uXMGO-lUjKf2nv3LoLh4d6iuRJ8-U4QXSq2EdbkbmX51Ik1fQb2I8I
Message-ID: <CAD=FV=XBWkK3zJ5_Mv5WFy5tBf_wcLKzqDDXTGxcwxy1v1qtDA@mail.gmail.com>
Subject: Re: [PATCH] drm/panel: novatek-nt36672a: Make use of prepare_prev_first
To: Alexey Minnekhanov <alexeymin@minlexx.ru>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Jessica Zhang <jesszhan0024@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar <quic_abhinavk@quicinc.com>, 
	dri-devel@lists.freedesktop.org, phone-devel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Sun, Dec 13, 2026 at 2:35=E2=80=AFPM Alexey Minnekhanov <alexeymin@minle=
xx.ru> wrote:
>
> The DSI link must be powered up to let panel driver to talk to the panel
> during prepare() callback execution. Set the prepare_prev_first flag to
> guarantee this. Errors without this patch look like:
>
>  sending dcs data ff 22 failed: -22
>
> Fixes: 9e15123eca79 ("drm/msm/dsi: Stop unconditionally powering up DSI h=
osts at modeset")
> Signed-off-by: Alexey Minnekhanov <alexeymin@minlexx.ru>
> ---
> Somehow this patch was forgotten during the last panel-nt36672a
> rework. But during recent testing on top of linux-next errors
> were reported, and we've found that this patch necessary to avoid
> DSI transfer errors during panel probe / power on.
>
> With it everything works: several screen off/on cycles went
> through with no DSI errors.
> ---
>  drivers/gpu/drm/panel/panel-novatek-nt36672a.c | 2 ++
>  1 file changed, 2 insertions(+)

Reviewed-by: Douglas Anderson <dianders@chromium.org>

Pushed to drm-misc-next. I put it there rather than -fixes since:
* Putting it on -fixes would have caused a merge conflict.
* The issue has been there for quite a while anyway, so presumably
landing in -next is fine.

[1/1] drm/panel: novatek-nt36672a: Make use of prepare_prev_first
      commit: 23a2cb3f31a6ce404d389cece9c48111793e67c3
