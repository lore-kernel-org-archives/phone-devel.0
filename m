Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797591952;
	b=fbFZH51eZCr6DNeaRXHairPBb0ZdqQFzEro71m8GxfA4Kgr46d0qZgpEWp6x5a6Gxyxt
	 roHHkdGxo98QZL0cTFYx2Q0RbCKV4//PT5AOfcDTiv7XUrrhK87tkNInBS6IExC82sUqg
	 eHmEK9DcXMRCjb3co7xD6WyQNl/9s2xNt78mY2ioJEWzyqJa93PFapygZq5HipbID+U6K
	 u1grpLvBbRcle2nFP2Em9IzT7M3las3VWMr6n4RhutXGI2reIQ4kAAvyCacARkcWKiDGQ
	 +548JpBJhkUwzB0l7NKmd7/RTCgKRBeJ41NJY2GNKYjTtPSzroIbCrxaOLy7E+0vllw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Wva1ayDkJ8sKsO/VAyub9naOZqh0c767BGIotLOnkZE=;
	b=yzfFq+nDFemc97jMwgDifTmWFFPA6WuOWaFIT6mffrY6SNOfzUHrj6QHk5gRKVL4WSAB
	 QKmj47wSabfSoxNuNcd/rZoMvjEJm/b7oSZhbuqfRSR7DHZ2p0M1GOomSFAzC2ws9154R
	 KuMtmMXLwPHHxxt4fzwvP/LxCyEt7AmVG0b9W4X1AefiFMrHd6B/bazG72YJVyTr+rm3v
	 i/5NkBZICAr7GOR6Mi07U1r0iu+CQSq2m05phv5pdWRTIff7phglhu8I8cJVEduDqTyXC
	 jgYPcRTqpXj7Q9MzZACRMR9q2WWTQGajbUpjeLHUbJR96LZxqp2J6uvSkiq9gV/6BIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U8VO7jKi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 005EC606A68D
	for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 11:05:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 005EC606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U8VO7jKi
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f0213202fdso8774885ad.3
        for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 03:05:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797591951; cv=none;
        d=google.com; s=arc-20260327;
        b=hhE+56CIPXFo31YGmCG11VeFb5/bGAmcuxXglMn328VZW1SxONhAXx72eUNmO+tc30
         U3mG3n9jwvRdgtXDTGVpm6oBHHGbuu/+l2k26cIYZ0R/ZLzXe9qGTT/BA8Iq+lwfxfT0
         uHwzl0yEnc5UTK7Ox0yGkXT3ynOtGGomw1aWxq69cHbqoqTA6xDhnv3Y4DhY8VDix5A9
         mqhNFwuG2M1IdSgscUkIWu2UuWMy1n036NLNJt7za3K+fa0Y5N92f5SV06Bd9jmI7T7y
         LjMB277NjjU8fNsbVV1mEak6o29kFxCvTGnt55Aet6spB+7PBwNJXp1NSrcgUHjLXQ2f
         BI0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Wva1ayDkJ8sKsO/VAyub9naOZqh0c767BGIotLOnkZE=;
        fh=z5Tl4xsc8sLTgqcaNltN9HgZ4dh0C3qg8pLbDlCPIB0=;
        b=QwihcHKXM+TemzufD2iTfBziodPnc+cCdp2lVsbFSJ1wSmZRRgr/NgG5Z9kJZi50ul
         QlDFYA7X9BZo61TkghK8ZEFul0eZVlksxV4uqP7pJBg/ZHv8eoc6OgbarMkhB9cro3kI
         lWlAJENRvlE3s4oUJFdnLWu9MhdcdAsuWnpJXmZAWSipq2RqwUUjn1xlIensWiDb2PHu
         TB7w8qAIdu6ldlO8plFESoK2Zq92lZUKb5xXwAF50+BgaJkaqK41Ln3up7Jiu/e37QDH
         pjxQdoze6NoH7mLq8Gi7Kd9niejfY+vs73gRp7ciUkmtepHSylHFg3JlkKxyq39dc5NR
         sbbw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797591951; x=1798196751; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wva1ayDkJ8sKsO/VAyub9naOZqh0c767BGIotLOnkZE=;
        b=U8VO7jKiSvGMdndP5wmPbo4YXev9AdJFKkjFmsLThMa4fvDOGkARvCh0gtzKnpC9CB
         CV9wibZEVJlZIdn7WvoGvEvss48L6cMgyW69Qq997dsUosYInGSzl7Kjk/ZDnSP6LM4Z
         lhdnrVTgPW087shx7tBnxPlGzfK8yKL7GPD0Yb6g00TM2Mt9SQdIN1os1niPuBMwkD0e
         Ks6r1nhFSVshC0jg1j14gYFcUsU+odtNGfl+NxJERqNP1ia/eGVyztA0XIcx/dlEj/Uo
         2GEG+R063ivQl+7/N9+v+S+HHXM0T6i/TV447k7wcKHk1rMceyBXBEDK2VJu+6GvWlvD
         jOmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591951; x=1798196751;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Wva1ayDkJ8sKsO/VAyub9naOZqh0c767BGIotLOnkZE=;
        b=ghI2bPhg9OExlabMn7kn32qc1cpHpT4z3m2NwMiQ5zPr3C5GgnJWNq/JfIDNkSDUHH
         Yl+QO/BjWC4CKqGVLOWA7tXMkfk+8YLwfTeCrQ4deqJ2Kv7jV02gTKI0m9Fnz3cCsl3I
         SiJuoPzFlJYLgzy7euFMpNKmkNvf43aQqRXuZDXMjGTFAEGb4n+wctFoQpmPr2rU8NFI
         GcwwP+yPHLtLzm4k6Y7cY3g/o7sDjS7gvRv1Co7MopVcz65ApQ452VALS4Sc90u6CLYo
         TrxYwtAlkSycyjkzwz/gP5iIei1UDUkl3rFRXhk7Mn+PmP15JhQasVDsGAR/cKuCUOD9
         r+8A==
X-Forwarded-Encrypted: i=1; AL+hErFPfef8ulr5wZ0EonH5gGjB92AqrPxJlkhumYs4mtVgYcOKZ78IIyEYOI5BwtaibLwJNFRgPXP2wTghfQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF6nBy8QY1fjvl/0bPsHCVlVhKdnW63h2ro5e0c1yYrl1URRUbm
	RhylACMi0HumkpKcoCCuKuW/wDymJnDg/A7SLLDEFhAJI15opcWwnyWCEBkgdAwQAtgIlf4aEQ/
	nuOUr58ddkj07/qCmOmj8h+uAaQrIXNs=
X-Gm-Gg: AZFdTZcLucFfuDJxYQRC/OAdWmfTnwNrXCeLF2bupWg7vbTTEOvGP6swKnCT2JMcB/y
	Kdi5/h7KUjWrwNUVxJ4NGex1ShQkldGWUdnC/6Oevha2qfhvsqRtD3H2aqQaT8EuIpEJGHyRApB
	+MhF9uRL93pribrU2q05xWoo4p00MjklbCtVrXJUcexO2Q9pG/LaKLx4ArJ3ocbdvXzNUuCNg2V
	F1xpQ3P/NnsJu5eZpxFcjUZj+CyyUQyLB+YWjLdTtOvRJcIs5kuu1ut1xfCGmqvwMAdt+DVqzjI
	SaVphhnbpgzeM5BavQuKRME0225fbv5MHPUjR+O+ndizILyfXgZCSeAHGXMJXELVGaVtbP/28mO
	Z3HGqvyIaHAqlKa6kSR4X101xJnIT6TzpufXmC8Mq5kMYGLK8Z9UmZJk4XDZJH72NFJtLYCARvy
	U55IqPMC5rUFKuHoRr1Rdz7JkCggP0d6+SLooT7CQEDqcMb3fz5B6MYGCiAaeoKldTv+lqLQ==
X-Received: by 2002:a17:903:32c8:b0:2df:35f1:8771 with SMTP id
 d9443c01a7336-2f548ca3877mr48277615ad.54.1797591951296; Fri, 18 Dec 2026
 03:05:51 -0800 (PST)
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-aries-audio-v3-0-d756b6ec56c3@yahoo.com> <20261217-aries-audio-v3-1-d756b6ec56c3@yahoo.com>
In-Reply-To: <20261217-aries-audio-v3-1-d756b6ec56c3@yahoo.com>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Fri, 18 Dec 2026 18:05:39 +0700
X-Gm-Features: Aa3M54o7XNjPBuHEhdoKJgNFPA3g5lLHpMvht0EfvdoMRlBdxLqDq0PM_Xwlwdw
Message-ID: <CAABR9nEAuzR=4fW8y_Z9PGHgq_JuEyFecj6B4YVT0dDLg9vCQg@mail.gmail.com>
Subject: Re: [PATCH v3 01/16] ASoC: mediatek: mt8192: Skip audio pin states a
 board doesn't define
To: venkat.yadlapati@yahoo.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Jiaxin Yu <jiaxin.yu@mediatek.com>, Shane Chien <shane.chien@mediatek.com>, 
	Chen-Yu Tsai <wenst@chromium.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-sound@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	phone-devel@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
	Stephan Gerhold <stephan@gerhold.net>
Content-Type: text/plain; charset="UTF-8"

> @@ -111,10 +111,14 @@ static int mt8192_afe_gpio_select(struct device *dev,
>                 return -EINVAL;
>         }
>
> +       /*
> +        * Boards that set the audio pins up once, with a default pinctrl
> +        * state, have no per-function states: nothing to switch then.
> +        */
>         if (!aud_gpios[type].gpio_prepare) {
> -               dev_warn(dev, "%s(), error, gpio type %d not prepared\n",
> -                        __func__, type);
> -               return -EIO;
> +               dev_dbg(dev, "%s(), gpio type %d not defined, skipped\n",
> +                       __func__, type);
> +               return 0;
>         }
>

Thanks for the fix, skipping undefined states makes sense to me.

One small question: gpio_prepare is also false when a pin state is
misspelled in the DT, since the lookup failure is only logged with
dev_dbg(). I wonder if returning 0 here could hide such a mistake?

Best regards,
Phuc
