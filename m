Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231664;
	b=26cgMwnx7aIIX6BXjg3i8GxG3k3QFrojwo2CFcLMiVT3MOw56kS9FJq4kMsdhZ+W+oAp
	 k7Xs2NbXJsW4qpKER3FMH4H9DA/JKejrSdUuUHlKQMk9jxdUkYiHI3B+j9tFdP4Ayn9Qv
	 lviz2h0FEGUTPKcJnSGptPoKdXVnw606TbOQzo7mvIpHvr28NoiMi8+4HY6VID+mOMMdZ
	 uKXmQ9tatsoIDvM02nAb12By35xLFNrhUbV4iLqIBW67Y95BuXr0ULwKIP7BjJWKvsKnV
	 RxhnEaWeR1TuxFRnda1JPAsy2uZ6QYWVvPwoWz2Rvf4biDPvEgStY0A39p/y2vEHpkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GlGxXiF83bmaSCm7MJmrBKUaxLZwsFvlVtvRebEq7jg=;
	b=YGMQB9a6P7uQcbU/thXkWiYaed4HgjKNIdq028WUFJ0Qe6q/sq9ODX6WiMeRbcgEq5MX
	 wHoWxxNMIcM7d8TzB5g2n8h6ZorrUMQxtsSjMur3jdH1UVugG86bZq5q0Nz67ksINbDNe
	 XD6Ex4o+uljRmDoUcEVsh9t9dit8VCCEDVTBMqPuMGmStMMpofMO5YN8iKMIZyjOLvQWt
	 AxC2NvWsSW9QHz8CLfzyLYnuai0+u5MovWqi+xfBMwB3mI157deS9rdAyqTEVeFnQjmak
	 pnsPnygnR0hpjjDRkedKvurvrZ/3uJkWtUFpV6fUYdxE8OZh16C/Qv67aIg6HwRmQxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z491H25F;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 051CA606A32C
	for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 07:01:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 051CA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z491H25F
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so30047465e9.3
        for <phone-devel@vger.kernel.org>; Sun, 13 Dec 2026 23:01:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797231662; x=1797836462; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GlGxXiF83bmaSCm7MJmrBKUaxLZwsFvlVtvRebEq7jg=;
        b=z491H25FXcsI1tdtFfc3gw9+HIPyBZc41rrT6PzgaT7xfSyWSfXKBRHnsPlhTFVA7m
         RnznxuTlqQ11FUTXkmoCbqS2pPZL66F/wMGimUR+hHjqcAR0uqQEK6YfVp9qR9iUHGh+
         QKQcc2FO85D9xI4FnW7DeF+DP4RK3mEvlIrpCutw4+sOqA+cr+Di6rqnJQqpk6+0AebY
         cB3F9WTTY4sI9URkqGfxA9Y7PfW57Ja6PcVW5g45FR6AQzxBfIERiMfSW84gog3TDu/w
         p5zm1ovAxZ/GuV9BWF+oNnCb9z1NSewg5jMnkKrkyN4xixMwfSFn7bUGZ58Qh2BPgmaD
         e61A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797231662; x=1797836462;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GlGxXiF83bmaSCm7MJmrBKUaxLZwsFvlVtvRebEq7jg=;
        b=srvJkly0lZ9asIJY+TZYkr51m3cUvSxRiB9aIQMUmWpcBnDyr+Rsg+hc3xBeardg0x
         hFIWfIzBcCVN0Fxv4tAPIik/qgjrVbFGAMKZ9lkLm/SWM18SK+tQ4gekgBMNHXjsm61w
         nNyPfJFTbB7imsCMSYpHbRRBJBxm++txee8iUWLb6PppE2GDT4Mh7iGlCoiNKnmdtv0Q
         lh3MKf023Mg4pRLnXlD/sUdLb+ragXjyKJpfGHXQbDg0BhM50NrAs3WycZ9lYQTjCKT2
         pfyF/Oh9Ck2OKEUf8Rs/ghtr8SIlI8nORjrif6x82ZCZ0qwRLDzih76thhsjQIkv7rp8
         aQ1g==
X-Forwarded-Encrypted: i=1; AL+hErGtS7ZdsfOpdKYfZSpVTZVeeqTr7uQANBd4ShPJRQcSBUn6Dyjrk1xoOVWHWvkbT04IJKKuhJOZs0IlRg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8/b20XVKIpehYGSxnPBgouWAow0oG11i6cczvjkr1aOI2RLkwI
	2MOI8CbMC6o7ZapIYQtGCU0iKs1vEyPGA/sqna93XI/ec9ATWBhliMxc
X-Gm-Gg: AZFdTZeLVRNRv3ZRv1XpSWoFlLlQgKYVb4qTxbHW5PtaezzZPmmIuAhmwsskICBYNbS
	1XBwfW9pi0p1jyocCs2MrC63Vymeu8qK6AymA3Sopr3EbGI0dpF6NgUH1Lh3Xgd98Sm8yZood0P
	35BhVEGld3pKDfKwH64V4c5Bcwrjnt8tjsN7tNjc5gQLHCSvh+OhudlGSKx1dbANViasNZbqV7r
	nFfm9rNcRWcaBjRKzXCnpTi7uwwRAmYKrxRUZfq53PlQczJAP/QVuLGBlbpvHxrAdONfrMDeBtp
	lglphcUn/rlo6GjI4Ao4e9ulqRZOT5UMSk/lnMLO4XdURst24/Zx4A9rLzv4/tz5FH9+YmGQVlu
	4UpB0OEMKijkmAo2OLoJtnDCc4dEfJiQM76K2vFHK78m8ogPGQ1KeTDk091wBWGSG5d146LS5HZ
	qK8uLnZ1PNHbJokrkw0Qg9xA6a/9UGxqdoiHnGYGFLxnEBFDo1BzutOl7WRg1EH8T2Mnogb6NZ7
	bi2fwShCctB2tqvk0z5yIziSa2hzAVwsguocK514gkM4X10wPZR74leUEGyPxlKnTvwAg1PGsjD
	3NjzP/w2UIJHyIFxtfFuBOgH0ej+mD5ZYe0158yyNx1FDPraXewWQuYZSE7tEud7HQ==
X-Received: by 2002:a05:600c:3f0c:b0:4bc:2433:5213 with SMTP id 5b1f17b1804b1-4bc36784daamr99464705e9.0.1797231662177;
        Sun, 13 Dec 2026 23:01:02 -0800 (PST)
Received: from localhost.localdomain ([130.61.107.245])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a3f92aasm245685605e9.2.2026.12.13.23.01.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:01:01 -0800 (PST)
From: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org,
	crofts@kernel.org
Subject: Re: [PATCH v4 2/2] iio: proximity: add Imagis ISG5320A SAR sensor driver
Date: Mon, 14 Dec 2026 10:00:59 +0300
Message-ID: <20261214070059.1261562-1-tadilhusrev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213233226.61bf353d@jic23-hlaptop>
References: <20261213233226.61bf353d@jic23-hlaptop>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, 13 Dec 2026 23:32:26 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

> The comment about still open rather suggests that we aren't
> really ready to move on to v5. We are at point in the cycle where
> nothing new is going upstream anyway until 7.6 and merge window for
> that is about 3 months away. So plenty of time to discuss any feedback
> before moving on.

Fair, and understood. I jumped the gun. I'll hold the next respin until
the open points are actually resolved rather than carrying them forward
as TODOs in the cover letter.

> I think that was a reference to stuff that sashiko tends to focus
> on where it points out a sequence leaves us out of sync or similar.

Understood. I'll let those error paths just propagate the regmap error
and rely on the reset + initialize + mode_normal bring-up to resync,
rather than adding compensating code to paper over a transient bus
failure.

> What's the purpose of having the marking? These flows are not complex
> so it seems unlikely we are going to get obscure bugs slipping in. For
> me that means the lockdep markings bring limited extra value.

Agreed. I'll drop the lockdep_assert_held() checks in
isg5320a_read_sample() and isg5320a_read_irq_status(); the locking in
those two callers is local and obvious.

> Given you plan to make that change I'd have much preferred you did
> so before sending a new version out.

Noted, and sorry for the churn. For v6, events_on()/events_off() will
take a single manual pm_runtime_resume_and_get() /
pm_runtime_put_autosuspend() reference (dropping the
PM_RUNTIME_ACQUIRE_AUTOSUSPEND() + pm_runtime_get_noresume() pair), with
manual unlock on the error paths. That also lets me enable/disable the
host IRQ together with the events (IRQF_NO_AUTOEN), which cleans up a
couple of the Sashiko points at the same time.

Thanks,
Adil
