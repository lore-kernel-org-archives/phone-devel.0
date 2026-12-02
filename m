Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796183171;
	b=khf9ctKONScSntQXR0FjQFIOCmJLuJz1rwdGeXhOD+mcYwgI+7Z6q0xecbWhewOs5j6E
	 phAOq241ipElL1bLiJK3ZXJ7TCZf4kkR9MR/EKVz1RzCJUPROi9cZRBsUg+XBYxQHJgjl
	 Q3bKQGucq/IvdcYwmQuNzj28Qro+2ba4rv9QXt20rQ3pxJ6M9Bc/gjI5swIhqMm1T22YQ
	 Y1/QvbhR5+cIHNG1Hv34tn7/sOe5So3zUQIxdPfbixySau1hTo0eE5uVHzesU64CMJhsi
	 TisSw5sc+pQ+a3/w47iSb6j3nZ9qBY9z55ZnZZhlyRb53nsfAKs/0jHm71Ap5KAJaVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=W/WRuBWaVXrqUiaavGCC4/sn3QZK/zFkIxmpKfaYBYg=;
	b=nn5kj9L56xGoNG6553Ue1UH1PThp4dJqEZbxhY1bADigtm/YRBoxyxVLh7uoIq41Zcx2
	 hzuIaf41fcbrjwyAktKui+t3LKGLUR7B2ehFu7NroU4xhLngwVGVW1eE6lamCRO3R3hI0
	 bhIuREdBglQ0BJgHz0h4aKqEOFPJ+gp8Bgy4K4p/pciecxIAd0EFt2frMiaYNenHIrtBp
	 uL91QahcawP6jpmah/IiBqzZRaRI8qCWRdQOEJ1rmuSsc0nCM3eRqhnTT2e59etEtgeCS
	 P6j8/R8bG3DtSd2bIoUIReOEc4N0MPB/8qCaYqCjSKNBe0u5ILOZHWkCKXdTQFJMmsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=hYbuFp6l;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5CEF606A322
	for <phone-devel@vger.kernel.org>; Wed,  2 Dec 2026 03:46:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5CEF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=hYbuFp6l
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6ba380cd8dbso17009317a12.3
        for <phone-devel@vger.kernel.org>; Tue, 01 Dec 2026 19:46:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796183169; x=1796787969; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W/WRuBWaVXrqUiaavGCC4/sn3QZK/zFkIxmpKfaYBYg=;
        b=hYbuFp6l0XseH5TKwcu3bqCkefGwW73yAlZrnSi42Vj6RG58YQTk/U2xEMAK53Ws7N
         QYiO5TIQ+BO1/ZKkNBPYwooU5AeHS37hY1EBIsKIF839q3PvPCwR8CCahW0oOVEX/CIy
         cDAi5GyFlqHt/esjXWNaVmcYw7sBQQcdZHcpg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183169; x=1796787969;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W/WRuBWaVXrqUiaavGCC4/sn3QZK/zFkIxmpKfaYBYg=;
        b=KuD3ybcrA5WRiq0hbOZVPIVIgZow+aZuKeiFzel4dXgDdiOdJAZwaXMRZDLNqhuo+Y
         pHLfnw12S4MOV0DbYomSZO1DZziAGQJJdinPFVGu+lvrvhi69YHbFJLepvOx9kpit/cW
         +dftbZ/fcbZmFGkLGeZ9Me+DzvtRr01cj/OnpE4EVOJgl964ZbaB2iWCkbp+PLJGUp7f
         svQhhcpu858Ox3wYmd5fogpuZaMGeN8iAy3RqALrTGS16pr7Jpl1cHPGIiH7L9Wf3aoG
         2CbuEy5u40KrEJ6WVHfRotKGGnMdwhQ6inxIULpeiJRpPNawtADiOTV+94FlXzQoftHH
         lRYw==
X-Forwarded-Encrypted: i=1; AL+hErGNMRYM9Qkces/NimEFBwi1NZ1BfX4pKDpB4F1PWsKr0taE7z+UtLCPj5f75SzmNBR7PzrmlYtHGESouQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8+0JW11/kHLllP8eJhwHoA+cGkeS+nC4gi7kUsV51dysWShk8o
	JP389SJawo5efTj+mT4fUwuHEbERqy4H6d3XlSs6Eu2XFljTM+319MtzrTun7sJoI1Qrw6IaN3E
	gRKY5kkdG
X-Gm-Gg: AZFdTZfgxenNZ7JEo0lRiL5auhPs52A2wJnJyIlEd3+/AP7xJJNJuMLlM8jUyoOekes
	2BYLCi+ANG/cZP8OSwkJg65voJfVG36N6NFpfAdavhkyBKnrriIYA1C1RXiuMxhjWQkwr065I2c
	gd6t3XhV45NtWN/jTz1s9CE2Ttx5Eit5Mbe1OEgLJaa2O+OGHn0gCht6mhRjgYa8bzbMEYwcm/z
	XQJbJsrcD3B/fPKF479naH1PAYerRCD1UFIRC4uN9xqBW3zj5LlpyMy0hWY7fLj3B3wQLGDO+0X
	89ALkcyw1KmfQpkGQ2Nqov78vyMHwa6lSnY7H+le0dzAnAy0irxY04SNHaHeBMwh7Y9vbuuSVMz
	CgKBWVAhtYQJedzaYE1PYWhL1Mxa7vMqUOs4Fj2AMjP58guPFSEzW6ljARGUT7WQXXZTJ/kGAwi
	ZH3Z2i17m17tls7PA+5pE2fXsv9RJffrF9i0eQn37QW3ZC4IbGc5kb/LIVnF777+mhu+MHi0CWF
	WnOIGENYgkO77jmQD7pAAYuDs6zBbGhlSBfy43yfGuduHeBYxY2Wvsrckw1FKSpKxSlW+3wuxxX
	HNDXlBSrrgt7kEGAGK6so6nKx13/KCNi2y90x3wl8TbvPtkMZqlB4yNMDewfvh1YGeOZ
X-Received: by 2002:a05:6402:234d:b0:6ba:9132:8200 with SMTP id 4fb4d7f45d1cf-6baeb4ec3a7mr18961133a12.29.1796182798933;
        Tue, 01 Dec 2026 19:39:58 -0800 (PST)
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com. [209.85.208.48])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370fbf0esm15951377a12.23.2026.12.01.19.39.58
        for <phone-devel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 19:39:58 -0800 (PST)
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so12412141a12.1
        for <phone-devel@vger.kernel.org>; Tue, 01 Dec 2026 19:39:58 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGR6ZKVDr6Dn6GztchuPyT6tz2pxCv49wmAwTn+0bMHPib3JQsneGrXMMQjkRms/lffti9hK2ZfB8iFNQ==@vger.kernel.org
X-Received: by 2002:a05:600c:83c3:b0:4a1:7e77:c382 with SMTP id
 5b1f17b1804b1-4bb8880ad68mr765990825e9.5.1796182448783; Tue, 01 Dec 2026
 19:34:08 -0800 (PST)
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126-visionox-rm69299-enable-v2-0-d4aca6d50b05@ixit.cz> <20261126-visionox-rm69299-enable-v2-2-d4aca6d50b05@ixit.cz>
In-Reply-To: <20261126-visionox-rm69299-enable-v2-2-d4aca6d50b05@ixit.cz>
From: Doug Anderson <dianders@chromium.org>
Date: Tue, 1 Dec 2026 19:33:57 -0800
X-Gmail-Original-Message-ID: <CAD=FV=WRaB4qLfNa08jNyBfPgX0dWRNCeiDLyvaXgbH=ryjq=g@mail.gmail.com>
X-Gm-Features: Aa3M54r1U1GTKBxsYMZCy7c1AtZH0nJ29w9dHBSa5uHKeiG03408PWrFXyRWiME
Message-ID: <CAD=FV=WRaB4qLfNa08jNyBfPgX0dWRNCeiDLyvaXgbH=ryjq=g@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] drm/panel: visionox-rm69299: Move power_off() into unprepare()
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
> No need to have a separate visionox_rm69299_power_off() helper now that
> visionox_rm69299_unprepare() only handles powering off the panel.
>
> Signed-off-by: Guido G=C3=BCnther <agx@sigxcpu.org>
> [David: only fold power_off() into unprepare(), keeping power_on() in pre=
pare()]
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---
>  drivers/gpu/drm/panel/panel-visionox-rm69299.c | 13 ++++---------
>  1 file changed, 4 insertions(+), 9 deletions(-)

Seems OK to me.

Reviewed-by: Douglas Anderson <dianders@chromium.org>
