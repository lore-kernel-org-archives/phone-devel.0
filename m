Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154885;
	b=R++KILtOaxIPddctp3bhY47R1MxUfMAnO9hR8FyT/9++WJVNQ+6f8WJha+ZBBl+WLDTK
	 Rx4qo+A+BZxqkkSWvf+zSckEQxAzCZVw/rH6n5wzxTk8exhy8KWTc+PKdz3aIMhSBfBEX
	 f4wyI0XMbZkoGK2kjCGp73xQjwfZrnWnEp1tsR0bit0xaCYmIRqYm59Qeh8hT5cviU+Un
	 MGWptUvPpQisYCWOOkWvsAMOkVgduK/VIBR8uYdIVXG3GGPIElTzgSi0KAra1eJw4N49j
	 S55nDLcTTGrLduGV2yFFQseXf5AYGFxWvAVRroRUGBqS9pemIA5HvbZlVYrMpKzC9/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=KurDznjFDKWobbjn5O8kzlLersfyILSvIbP9rEI0hvA=;
	b=l0UBDrdQKXnQhatz8N0TpkQB0ywT8CaApQFAAua5zov8ZI9QPpwBbqZqlTtf7dpYDJ9e
	 4lSZ9iDbvb+QmFVuJyvYB36qvw9srFYjf1IP0CnSs57TF1zb6VEH9NBLjJkj+MkkazmLP
	 agj0oFbhKZ4DoUCXOGSEFWJObsp7OhWJ/Q8pskGstW7i8+6iB8qH9LPI15/3/Y+iQ3Nim
	 Ek76eo8Q2mVdWlH6gr+NMKvO0vEaeBF2UiI67mtC9c/tOH8f5YGscK3m/E3BjyHkN6qyN
	 KrqPYEm3Z08zCd2NrDTy4rfOCzduD1G8mSWKhE7ldX/eHoLHm+tXbj7+TZ8goQIxgdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dhRdj5PF;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 657DA606A320
	for <phone-devel@vger.kernel.org>; Tue,  1 Dec 2026 19:54:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 657DA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dhRdj5PF
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b59e19b33bso1306951c88.1
        for <phone-devel@vger.kernel.org>; Tue, 01 Dec 2026 11:54:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796154884; x=1796759684; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KurDznjFDKWobbjn5O8kzlLersfyILSvIbP9rEI0hvA=;
        b=dhRdj5PFCWwhYXLuff3ufe9rnLdcFuJVBQ7bulC35rIJjxGzhVSatilohSHBhqy10U
         v5CW1970JzxlIGGsuhtVr7hbY5uX9IHmMwgLH47kknnZeMUqY9PFqGHA0TNn4CL6L5ov
         boNjp/WAgtwmKFgXUxRb6mDgp5a8KDXLl+wEXcKPf0PUWHvFbuqDL6sknkEwGn0LFXPB
         1Kx3wNGx79Hdj8G88jCqlVQOjZzTw+5GpY8gatDinePROrubP57+oAPrY4Y2nUFvO56N
         4NYKEkpGrcpefACmSD2945vQS/hxyOn1Z6Rh3PXvUcofNKBMS0qaD8CxE0EH6lTQM0Wt
         47SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796154884; x=1796759684;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KurDznjFDKWobbjn5O8kzlLersfyILSvIbP9rEI0hvA=;
        b=Cy2GIHuJU6QuFidLbv72QSporUqLyrUj8Klqmu3rc0I5L+6O5HlAU/z4eENRIvlSHH
         vd9pBJVQMX9t5KSfaGKZELH3ZGUiyT66S5sMiTjbsKsZMZSVj8zsUJp/01S1HPkPejIa
         IStPt9zynOCtINCHcmIm9jYJSRcE60avBGodrbPuD19KqqhM06ccCAayEqKh1gHCRwwm
         lSflGznfdcUd5B10i8dIpabkD2qgP2cmZH0KtuKhOBbCQ2R/EHBxjbZheSLp5tl+W3ut
         2z4W09TXcyuNgRQ9GlBUKRRkZliYM3C+Amf3H3+akSfZj5SyyD6J/bF7gYmrOdIKqsar
         LJjA==
X-Forwarded-Encrypted: i=1; AL+hErGIy1a9azUn1rGhqSbLu5B0iDyzjpwPWsQmJYrcgCpLVXWm+Igyn6BnkhlIg4CpbAdxIAR1gFg5g2vupA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8anySZz/w9UdT1jteGi2XHz1IUcXkfciz8Upg7p8PebgZmj88e
	WgKQ6GE6Fv84n2DdDKYyLpouvp6sYyiH19KOrWvP3OdkqrqiSlPmNlnX
X-Gm-Gg: AZFdTZeZTnmMvp7n/81bfjm9MZLscb31xe1zxmOGOWttGJKO3Sx7NDzyr3kMM4fHRqR
	maQU4TP6gD5jgkzaMmxm8NDpSKfKLq/e6fhJ8loQY/+Vp5km7FxwuN1UO7rL99fvwj97Df9sxNn
	tpJ4nFZbQCWiSn5pZvB4f3RRofQN0ytvV5FQxtyMJSTyg+E+DQncGfKE+VUNBOmONCfI+C6/cp7
	cZJ9GcozBUrq0Vt8YP9iRXF/drnmQ8iBOt07R909/qKu3ErIk7wEBrb4C3XYwxh5VdWK3YFLidh
	quYTBJ3DhyZt6Y3MlYevx3/6qMKKKRADsEGo37aAEbbDm3Auydc/idXnnR39xzarlQXTPZat8NC
	ZG760aFWjMe8aN+cerV3bDLivL5LmGmbwFOc/+e8SPfxHOFJNmK24hSTyTrVTfE/4n+mQ+WJ2hE
	aAxu5il07OS4lSM95+OurYf0FFDJomxGU5ZESNnki0qogJAMs1qh4KQgbZhCIQ+0aatzln55KkE
	9RB3oSUJVh2DaK0n31gUV+2PDMdw42GrmLG9JmMDqj4CKMYQi0ctrhZ6IyVR95HprKuFE9gTroN
	ToGUzD7LJ3b2SIEKwtY8NClvEBFSOn1+5nSm5aLSY2Y3ZI+uFtWe7ald1/v13W+yFEQf
X-Received: by 2002:a05:7022:698b:b0:168:3243:c91a with SMTP id a92af1059eb24-1b556865248mr52554872c88.13.1796154884360;
        Tue, 01 Dec 2026 11:54:44 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:2b2:524a:9b40:57c6])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm137014709c88.14.2026.12.01.11.54.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:54:43 -0800 (PST)
Date: Tue, 01 Dec 2026 11:54:42 -0800
Message-ID: <a554467d03ce6d10b7da736c2e1332c6@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
	Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
	Fenglin Wu <fenglin.wu@oss.qualcomm.com>,
	Casey Connolly <casey@connolly.tech>,
	linux-arm-msm@vger.kernel.org,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH v8 3/9] Input: qcom-pmi8998-haptics - Add Qualcomm PMI8998 haptics driver
In-Reply-To: <fc9d0000-5a7f-4b1e-8ec9-3cefd185350f@ixit.cz>
References: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz> <20261130-qcom-pmi8998-haptics-v8-3-a64ecd72d3bb@ixit.cz> <e2198b0a278df12f939c0264cdf6be2b@gmail.com> <fc9d0000-5a7f-4b1e-8ec9-3cefd185350f@ixit.cz>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

On Tue, Dec 01, 2026 at 10:57:47AM +0100, David Heidelberg wrote:
> On 01/12/2026 05:48, Dmitry Torokhov wrote:
> > The biggest issue here is that the driver grew to over 2000 lines mostly
> > because it uses input_ff_create() and implements its own asynchronous FF
> > scheduler (effect array, request queue, spinlock, and multiple work
> > items). Since this hardware has no autonomous effect memory or replay
> > timer, please switch to input_ff_create_memless() like the other
> > vibrator drivers in drivers/input/misc/. That gives proper handling of
> > replay.delay, repeat counts, FF_GAIN, envelopes, and effect combining,
> > avoids hand-rolling partial FF_SINE and FF_CONSTANT support, and drops
> > the custom queue and work races (including the work()/erase() race
> > Sashiko pointed out).
>
> Hi Dmitry.
>
> What about our waveform buffer the HW has, I wouldn't be able to utilize it with 
> ff-memless, if I'm correct. While I currently dislike the extra complexity, the 
> problem why I went with this approach was mostly because ff-memless couldn't do 
> much.

Right, the question is if we actually need to support this unless we
agree on and document what custom waveform means and whether there are
real users of it. If not, then I do not think it makes sense to keep the
custom effect scheduler that is also limited.

Also, why do we need qcom,play-mode in DT at all if the hardware can
switch modes per effect? Are there boards that can't use direct mode for
normal effects?

>
> > 
> > As a heads up, I am looking into reworking the FF core and ff-memless to
> > better handle suspend, resume, and "slow" (sleepable) memoryless
> > devices. There is no need to wait on that work, though: a slim driver
> > built on the existing input_ff_create_memless() with a single
> > work_struct will be straightforward to adapt once those changes land.
>
> If I go for the memless, are there planned at least some changes to, f.e. use 
> the waveform buffers, e.g. opposite of memless?

No, my changes are only about suspend/resume and sleepable playback for
memoryless devices which should simplify this driver quite a bit.
If we really need to support FF_CUSTOM then we'll have to stay with
input_ff_create() (or move over to it at a later time).

Thanks.

-- 
Dmitry
