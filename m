Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575464;
	b=xy/I4FOplVVtxkTyjOTs4q03Bxw5MnYTsiAxZhGHMAo177u2gNX0IRaadJA/+JZ9wjJC
	 Z360xVQN/xBR3PvthfERjMDUfDNkE0Lo0J4Jo/I1rRhuN8e3Su/7Dc/l9z8RTT5/4/10W
	 5g6jIk1nnCWJpbYX/HMs2DvCU9AzJ3ja7Iqx52HeHptfAekxD+AchvByseQFWFvaGcFWr
	 v1+5yQEU/zMz5q3jxL9qXrDL/WaVIYCCRbXXj45L9VrI/QZKWBYXp+h/5YTZRjxLRV++Q
	 /72Y6UKCoBUO6x4JzxSJo1bFPL5ig5wJViKxvCzvc249+093oO+7LfrSQAiq00079Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KbOjVPo2ew5vanI35GN3BGVkCjJ5wi9530CcSIdE2B8=;
	b=QdC943DqiaYKMnJLRqKlIcsInUNrJQca4CzTykFfZlrFmZGi9d+acGt2BBClkaoNNEA2
	 /wt9vWH7SijujDkhLebMy7lYVHxpa1HH9wYZoongx4sSOKK9zTuXo7rldRJbNlfqJsiqQ
	 GZskJM7z96Ty3od4Su80iqHkyZpLBz2RIPf7Ln4ocIGTz3rDZ/O9wrMlOg321qVWmCAJb
	 Z+JsmXwgmYUPdXvyd/iFdWIe6+5y6MpMZ5zUGlQwzBO3JbJh4kKdVAmI4VueB/M4Geol7
	 ZawINXBQhBxLDdh2+CwmF+c5HHS16ktbyo+CX+gceo94d8RTsY3gtxsEpiBupPAqvKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kNQzrgVU;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06839606A6B5
	for <phone-devel@vger.kernel.org>; Sun,  6 Dec 2026 16:44:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06839606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kNQzrgVU
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c52748f6330so244093066b.1
        for <phone-devel@vger.kernel.org>; Sun, 06 Dec 2026 08:44:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575462; x=1797180262; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KbOjVPo2ew5vanI35GN3BGVkCjJ5wi9530CcSIdE2B8=;
        b=kNQzrgVUstBGR4mxRst8ju6SFoQT2XEDHomux1O31jEbkV6PdpcVLQLSpBzCPLo9bG
         UAimHHtCtbbUUGBE+O4eAubHDghJh3KtJAgRrkqlztdvtU0mJkD9ZqUsn6TGqru/uGhO
         U4Y6KoGSNbgBKm5nPXS4d+riCxIfpCUkrM3XctprmgBganJX/sJMuwiDWrwXgTV8g6km
         s9EYI30F3R98nzgiHiAKdtdG2uRtrqf9b/6thmd2sZrdO98n/etAAnE+wQURh1vlmrq1
         UtUbQWb96TBT9knoQv8B/cLfPpfBwmGE9mDQgVNfW5HrnPf1KcsMh1l9cxuSY9/94+ji
         xaNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575462; x=1797180262;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KbOjVPo2ew5vanI35GN3BGVkCjJ5wi9530CcSIdE2B8=;
        b=O7NW1RaN1C/DAOTU4mwqCXAOIlCYCCpA3isfXyEBM7MYNHSUpaZF8AaijHZivFiGWM
         m6cgP9Zz0eBiPAIwRPbx4VkHirG52KvdZ1L7uXQ7IfTO0rmOu+QaLmR0kDi7JHeQaEUr
         zcqVTqSZdup+QUacdzStcLbhHgO/GHlPcuQpu6bUG86lzENw6GGXP+HCFc2Z2vDZMYTA
         ujc8+Kt3aonGb/gfZTpKrNuoYZ6ohqznSUct6Ov75qibacJu6xO+ZXGW9CPdVU5ZQdgC
         ih2JEJY54o0DY2kkLmlvUWBOIQhNaEcWybC6qR09N6jMwFR5A53O9zRMtZKugdAYNqcD
         iUwg==
X-Forwarded-Encrypted: i=1; AL+hErEIIe08MjTixAJAChLOiK94oLes+1lIjqX5gzjse8GoHLovOwQdc5l8LMkq/BrAp1W09KjFD6qBJ1xQIA==@vger.kernel.org
X-Gm-Message-State: APuU4Z881Ny8Zv7fQUoT/Afa/+7ZfgXFUUAgLakYlcyjWLwrBMKNGQJ+
	rCNGUJgqx/GNsP05bEeuNYKqeRXml4NQjlIwJYkPDL0mVpD+uujKOH0U
X-Gm-Gg: AZFdTZddfrGJ+bMNvCymLr21ucsZvEDDppGthyz89zqDEccS6ncmYN4jtsJ7Ilc39zH
	eJwJRX2C0xbao4LcOos6NIyBET3E1HdP5+gk+9a1hxbUJ5RxBXd3JEThRXzJkToDw2bo+o2tCSY
	0RVY4ZjyFGzoZtc54G8IJusoUXCpv4UAB0dJ46vTkvzd1gTehCd2mYyqVePXba5G1f+2+dr2wUr
	FOqu1GdE/+GnZBRumxQYQM/mrwfphRa2Qqz/PvQK5gyXRcbWsYHF1x5bJw2itGIsRxrkDA0ewDl
	vEflXVqgmsSe2UspTDVc8HAsHILVowCkkoE5qomvp/OeRtU9mJX8jznTZIB3/YAob4/3U74hav+
	AF9JVVB9Zf3AfMMIhi6WdLP/w1K1N+mjhFEK/sfIno+6MsslwBockukBvjEYYkcKsuhMR173AiY
	RXXNWeMjA/BpqrkYV0S4RO/nT2lJn71GiBx1+c2+nWiIc32/xciWVrsBDYJLlW3Fy4Jq2WiCGVz
	nw6a88gc19rtqwsXS0+mHlxehhaOk8kslD8u3sJMFYqLMll6jHHauw9HLcnACt4pszvy3rWxkXM
	t/SGrhbwFyqlBuIi99BaR3z9twmFUftvifI70dvac/dVtLQ=
X-Received: by 2002:a17:907:60c9:b0:c51:282b:5489 with SMTP id a640c23a62f3a-c5261a3985fmr488732366b.3.1796575462229;
        Sun, 06 Dec 2026 08:44:22 -0800 (PST)
Received: from localhost.localdomain ([195.155.168.196])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b724esm348230866b.42.2026.12.06.08.44.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:44:21 -0800 (PST)
From: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>,
	jic23@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org,
	crofts@kernel.org
Subject: Re: [PATCH v4 0/2] iio: proximity: add Imagis ISG5320A (Samsung Galaxy XCover5)
Date: Sun,  6 Dec 2026 19:44:19 +0300
Message-ID: <20261206164418.1881017-2-tadilhusrev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axPwm2b85mMpF6CD@ashevche-desk.local>
References: <axPwm2b85mMpF6CD@ashevche-desk.local>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sat, Dec 05, 2026 at 01:08:11PM +0200, Andy Shevchenko wrote:
> > Andy asked on v1 why this is a brand new driver: mainline has no driver
> > for this chip or its register map. The two Imagis drivers in the tree,
> > drivers/input/touchscreen/imagis.c (IST30xx touchscreen controllers)
> > and drivers/input/misc/isa1200.c (a haptic driver), are for unrelated
> > devices, and the SAR drivers in drivers/iio/proximity are for chips
> > from other vendors (Semtech, Awinic, TYHX).
>
> Right, but sometimes different vendors doesn't mean completely different IPs.
> Have you checked for similarities? (I think it's implied by "mainline has no
> driver for this chip or its register map".)

Yes, I compared the register map and the programming model against the
existing IIO SAR/proximity drivers before writing a new one, not just the
names:

  - Semtech sx9310/sx9324/sx9360/sx9500 (sx_common core): status in
    STAT0/STAT1 with CONVDONE/FAR/CLOSE as an IRQ mask (BIT(3)/BIT(5)/
    BIT(6)), phase- and PROX_CTRL-based configuration, no protect or
    soft-reset handshake.
  - Awinic aw96103: 16-bit register addresses (IRQSRC 0xF080, RESET
    0xFF0C, CHIPID 0xFF10 reading 0xa961), configured from a firmware
    blob.
  - TYHX hx9023s: CHIP_ID 0x1D, PROX_STATUS 0x6B, also firmware-driven.

The ISG5320A matches none of them. It is an 8-bit register map with a
single IRQSTS byte (CLOSE/FAR in BIT(4)), a protect-unlock handshake
(write 0xDE to 0xCD) and soft reset (0xDE to 0xFD), and a two-stage
coarse/fine (CFCAL via SCANCTRL1) then baseline (BFCAL via SCANCTRL2)
calibration; a sample is a 16-bit CDC value and its 16-bit baseline. None
of that register-level behaviour is shared with the Semtech, Awinic or
TYHX parts. The only thing in common is the generic "capacitive SAR with
a CLOSE/FAR interrupt" model, which is already abstracted by the IIO
proximity channel and threshold-event ABI this driver plugs into.

So there is no register-level IP to reuse, which is why this is a separate
driver rather than an extension of an existing one. I'll add a short
version of this to the cover letter in the next revision.

Thanks,
Adil
