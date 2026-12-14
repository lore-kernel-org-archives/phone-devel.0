Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231678;
	b=4Gdnnx0+wrTQ1JErZMXvPyJnOH4xwnGTdUx7ZFuOOm6yEWhfEMpwfzimmFBqtPWdReSN
	 2r4oXtNnNmwkDKPKi81ctI+TP8rGUU/dCyClmcFZwfksBAoInt9240qSzC6oI6mhB4WRn
	 1yOA+HNksuFscA8VZgd6wRTQNlYEqD6RRRqDWFS/YfNnH8pkRrqa/2/s4l6uvTELBW1lk
	 W3V0ldmMk6Ya0tnZuFLjMDmC7gIIMg5eFMVk35cQIZCdJsPHipRPGU4igyb8bFQOVcLTx
	 HefMpndUXsBQ0Ucpjeqd+kaHaLjBJDd50k0pjgbvXWT25xJ7hiLVJluebpjSkzpuaDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GxE5un3J8RVbHHwT8ko/QndYxA6H4StrNXgZ9Lz2b4E=;
	b=TEty2tfDP3FuQjJuTOE0/MiIMQlMYif7lQYl+lrj7I5adoxC/f6Hk0J2VKTfX03PjKK9
	 l86dE+pfNZvelVSzo+OQWPrnYWkGRbTMYI5J5xJHD5lcxZASao2cszLgXQy2F+S6tr0Re
	 QO/YpK6LP9/xeKzmxh8fmEa+bhExvc8CEKecnaSvGhjQwRQZ62fqeOqDXLN44vok1Ktds
	 KELJ6WDsuQJXljrk9mvy0BbVng8mvA3GgT8wHAGa12QtDl8BUt4RtEyyBkgJo9sxVUO4+
	 jtRvJcoulv9ljMBfh+xcdCF6ezJPUL1Q65gtxXKSMCJL0sYw/sJy5pFlqB7h9YcetqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="llob/f+N";
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5C8C606A336
	for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 07:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5C8C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=llob/f+N
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-49412eb1474so1615486f8f.3
        for <phone-devel@vger.kernel.org>; Sun, 13 Dec 2026 23:01:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797231676; x=1797836476; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GxE5un3J8RVbHHwT8ko/QndYxA6H4StrNXgZ9Lz2b4E=;
        b=llob/f+N3o9TYIWwOT47Cu6UbHJ28x4hSIZjYeP6a4z1RsQE5tvc5OVfmrhpdNviiU
         D8CrrcruSrb6Xjlt0V48AdCsHrq+HRC4Zpjnfh5L3naN1BF5IGacn58pjdfANVK1BsP1
         +vUlzr89DpcYHONUxhcLBSXB9BsPzcw2pasz18ypYXzXgaFHfxFCPpWEWJ4YHdg6lJNo
         npOsw9V3wDXPclRtSnO4LxkqgcbMKWhVfBd0wY8EW/QeFM+eyM/9cD4kCa/uiKpyhyN3
         WkeIR+apBX0o7a0iOtxE7RErTkaIOLhldrQ3y4/TWzF18OcMGMPqZqj3hF+4stg3atIu
         H5ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797231676; x=1797836476;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GxE5un3J8RVbHHwT8ko/QndYxA6H4StrNXgZ9Lz2b4E=;
        b=SAd4AiPN96PWGeIY2cUH9bfUCGJDgDu8wAqYGORp9jPHMfVcheUBCy+LIxTNe2DQdP
         T5M5pnp9cX0Xs+rlOAdk+mt1pYARLiXWD8K2HEsh5X8p1uC6qbRmzT4HNtIJoQIR/iaz
         AwWglANK+9VJxsJfpyB/3NxTk7sCbh7f1Zv55a1JtKhvmPyOOlqKj6nB8tJ6t/QoC+P9
         u3P/TcT1eJbSks+VxJN4eerA/9RnMFtKlg150bvqh2kQEQeo8+SB45eYuQEjo8kZfCRr
         XgWB1V59SUQ185rlgwUKfXvKmy05yfjxd55Gmyab/LGGj4VNT3QDNuVjaiMOYwLnEvNB
         4Viw==
X-Forwarded-Encrypted: i=1; AL+hErGwmLwh9EPZr0Bjkhg1sPriT6hC4AGHEDpFF4HVj3TNHGMEqdW7d7iPVhUpQ/MGCHNCFXgHJ3ksx/V/CA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE0LLCCAqiBqxr5s65HdPxe7qqL3YtYDBSxG5xTv4R3unujmP8l
	E4ly5u9VYDdn9H7Bx//9V26s3VY4WzQuFHCeVKuGg4W2pILDqi8B2EQ3
X-Gm-Gg: AZFdTZe+GL7V46IeoL2X8TbOjFga5a8jnojL+xWTANEJjrFu5vAnFXDdjCBugdznuL1
	MPaa96q4fHtsnRdDh/ZjBQCkE1sTh19PQDzYybyXe2mfptLXOd+l+R3beJZiN0Z+7M4KSKQtqiN
	nYyyVgLzPvKEjDYHKQ1/haAbRJQeYa/1rqyLyMxQk3zwCb3SX+FeJp1DEyHSyc+pzDIeYjOpe1O
	vrIF+N1KLvCE7LtIW6CIOZF1NdV2l9ma614Q6GXNQEiVruKLQWV+Am7RDHC+z4sVNwbrj/tk39S
	SmrFuZsjRhPFXVwrpx8y8snGNH3QZWDcHdgDKD8l4qJnc/e+pPl2vngWnsguhJGny4AFfuKxTFe
	V0qm8f+vgVgJNsO9ZJofue5XfkcvPNqnHpHPuhfReonVXCJcDpYMp53hKgrHQlIzt7LhvvbZwlG
	lSmiGeP+fC03QmNSnkXwn8Buted2m51xYCOXsaAXK693x9UV1LMg0rrNE1kGn1qvnLhz10dYy/o
	4HZLAXmSkI/SOJ0PdIdO+0tq+sPxEL/vrZ5FdI3u56bIOtg3YJ+NcHitd5VKesQTzV0eliPDWST
	cCw9j1IEy/W29DhzfGj6z+xhp9PHq/Nsybb8s4BC1t4e
X-Received: by 2002:adf:e013:0:10b0:492:a72:9303 with SMTP id ffacd0b85a97d-4e4e4bf3e13mr6840715f8f.22.1797231675944;
        Sun, 13 Dec 2026 23:01:15 -0800 (PST)
Received: from localhost.localdomain ([130.61.107.245])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d9157sm8002447f8f.26.2026.12.13.23.01.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:01:14 -0800 (PST)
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
Subject: Re: [PATCH v5 0/2] iio: proximity: add Imagis ISG5320A (Samsung Galaxy XCover5)
Date: Mon, 14 Dec 2026 10:01:11 +0300
Message-ID: <20261214070112.1262511-1-tadilhusrev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213233612.183712f6@jic23-hlaptop>
References: <20261213233612.183712f6@jic23-hlaptop>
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

On Sun, 13 Dec 2026 23:36:12 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

> Take a look at what Sashiko has called out.
> I haven't looked into any of them, but there is a fair bit there.
> If they are wrong, then just reply to the thread to say why:

Done - I've replied point by point on the 2/2 thread. Short version:
five are real and I'll fix them in v6 (the uninitialised cdc/base
subtraction, the auto-enabled IRQ not gated on ev_enabled, the
IRQSTS-before-IRQSRC order in events_on(), the missing synchronize_irq()
on the teardown path, and the double runtime PM get). One is just stale
changelog wording I'll correct. The last - pm_ops omitting system-sleep
callbacks - is deliberate; I've laid out the reasoning there and offered
to switch to force_suspend/resume if you'd prefer it.

Thanks,
Adil
