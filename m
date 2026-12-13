Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198531;
	b=ICbjacoSxONy06ji7b74uwFfiflOWgQKiQ8fLhVsdjjvUVuYEpWsG9JyXfkMN0M57jr8
	 iwJmvH0zyHRsAaPdF4bG6Bj/91GiAbWfbVjtfWRXqKCnPrjJ0EKIU0hKwJua+L0AbLMVs
	 atIjV49IlyGBK2T+b6bRnjprcN/BkJoqYkIzsUE0qXdAzjLiEXgNZp/6B3YnoW+g2BUmb
	 rYU6Osl5i2rdWB1pCzdDixmOmw0YTenmeeFKwn688Danz6DAuI1KmQzh4OrSc0S94hYxr
	 +HRH1BcS+Vf6T0+U4yJjpK3THZr5SFWVZH6MLQZVu16cUPWOlyLUb5FuJdDYAB6MSTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wye8vx5RtvyfNGwV53Xe41kmLWnqqzj7TAGIeMkuGgI=;
	b=TzvP15ldChUWe9MM3b+Ssl0bIMUvWwchMSTtw1E5t8GKy/4tnxy6GqJIAecZQ7nHU2Qq
	 nimHZ/mBSigiW25bX2cdjeOtrRgJtMsLG00bFFkWtiZ0ueYGmixDuVfijQXNGBkI+wp6Y
	 62T1VX9DVEfm62oq2pg5rJ+F4AT6fYvWCpQ9GY9fd1K+Q5k6YF/o94oiSOvpBKJ7b7WHf
	 RVWJB3hkbHIeQHXmJIw2Q6RYtodXhFqrlkvhIp1icrbi03iEB5G5FJaGzQLmNjDppIOIA
	 VRqfKJJxrAll9BJ6VdG7A7J7Ji7opaAE+hfoM4T7yJnYAvmuUvR+pslnMuOYip6uygQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FDG4pxlH;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67FE3606A31D
	for <phone-devel@vger.kernel.org>; Sun, 13 Dec 2026 21:48:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67FE3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FDG4pxlH
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6c413d329b5so1548704a12.0
        for <phone-devel@vger.kernel.org>; Sun, 13 Dec 2026 13:48:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797198530; x=1797803330; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wye8vx5RtvyfNGwV53Xe41kmLWnqqzj7TAGIeMkuGgI=;
        b=FDG4pxlHnebTOZMZC4Gr2A6A+LR0ljiQlheG2Z0r7tKEOi38P7TLdaWBKqFAQf5B4x
         NLYvvx9AVG/EEChPY9dM6q2dmMHcRsV52nPRw8FPlOGCVwfSzfPjvPJJinEBbvSJmVq7
         l3XQ8Kb8qRrZggx/uK4c0nG/HwnAifvNzKUsPjFScShbDieDGJCQuFYrSCLisT1ccRnq
         A4u06fDCF2cqYauLQRAse+1H4bkdiV6xD10+h6J53oKlT/h2c6yG3pZa2Sz6eUcee0yv
         7kS118MetFLcXFakQ2fPlaTtSeopjxsy4DAr63pj7sTziYfxrR7/ux87J39OVLzcXq0z
         plnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797198530; x=1797803330;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wye8vx5RtvyfNGwV53Xe41kmLWnqqzj7TAGIeMkuGgI=;
        b=nKxiarDaC0xCMwJl0UQEBzftCf9q7lIMxAAZTlSYQhwCl+IjGS7oJuBhAxaGgpJul/
         h29S4AdGHZkVm3CZkg5QHoZxZHRdtEDzitcWDZPYWPjazG6zFxKs3PGfTqkvy1AbzZI9
         WsaTDlZWiWDUIyixOtp+k8nTEnZUKOdSKx6PP/sPacKDFwD9v5jSWp1mScw0E8NIcmVJ
         Q418O3vthIhGETMn2XpEP9KYwCA/bm0AOHRDhj3dkdH8sSXVLUjMr4bebcf/Qht2RAA4
         h27LuXuzUSA9SgrR7feUkm1olHlCmjTcw417ZnA9Kpj4Y9ElXPRYUcfoolScfojq8n2+
         cmgQ==
X-Forwarded-Encrypted: i=1; AL+hErE0z+oPUPHAXCeZYOEn6ViAj4M5rGkypEBr2pHfEindCFoA+shyb2YpAmridS3RtjmDm16tyM4rmLMp3A==@vger.kernel.org
X-Gm-Message-State: AB4q+uERSsxHyKrKr7qGWAYgDIu3gMp1IVbOFRnApl28S7029aNDI1Jp
	S9K5bG+Yd3JJaC0FOFsUORWGZZ2rh4RzZ0Y/P4rE/Hs2cgINlgIrfDoR
X-Gm-Gg: AZFdTZcdCXItLK456nLUw5IZ/B7JiKR8C++DWb4mw3Y5ZJ2mVghsE5ZpB1KbfMb26PF
	yplQFFCqTfpd5ababmcB1CAUZfcOeIm8CiI3cfkA+yT9/BLRjtfJ/Nj4LN39q7pyZM5/ibgwjGF
	0X4lx1HbsJqAaMnP/1CFCSzUifQDwJDM/PxuER2vdz6XpL7ertjXWZmb7Jpd2ssvd1YXG1Xu461
	/cqXix28BHfo7RizVq0QLDCZDFMBT13bNJzSvuMVCb4BHrNS+THcmEmHXXWHKBCGifxao0dzSyw
	ejoLasHS0wCU0xouQa+mDuKJavdeUStKlTc09D4LZTuzRvGzs7CHHztWTMhuhBx6pJs6KcwstWK
	FPqaDLNt4AA7Avot3UvCvtGlY1X45YZj9m6RhNSvf79OC0PVm4URZjB3tIkLUaYA2nq2gBrtBuL
	OQQ6CzWJ/GHDkxY3C05g9WKVvmTUO2pEQCrjFSFIpkOXsvSrm3LhUu75HLpP4w/PqdrEW92Kx99
	QqCbtzFURZbb05iUVbINX1Qrp/gYP6eFMxXCoyJo82BUSTEt2zvX2O62nAaLCmlnljwAysE1X4n
	tbVaJCB+tNZGNiYaWABeRgXe4mk4cpxzEQBoGatqfSmtkqw=
X-Received: by 2002:a05:6402:1955:b0:6c5:dff7:4f1c with SMTP id 4fb4d7f45d1cf-6c5dff75385mr383747a12.15.1797198529591;
        Sun, 13 Dec 2026 13:48:49 -0800 (PST)
Received: from localhost.localdomain ([195.155.168.196])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40d5331cesm1464689a12.19.2026.12.13.13.48.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:48:47 -0800 (PST)
From: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org,
	Joshua Crofts <crofts@kernel.org>
Subject: Re: [PATCH v4 2/2] iio: proximity: add Imagis ISG5320A SAR sensor driver
Date: Mon, 14 Dec 2026 00:48:44 +0300
Message-ID: <20261213214843.2830338-2-tadilhusrev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206234409.0ac7d635@jic23-hlaptop>
References: <20261206234409.0ac7d635@jic23-hlaptop>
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

On Sun, 6 Dec 2026 23:44:09 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

Thanks for the review. v5 is out; what it picks up from your comments,
and what is still open, below.

Done in v5:

> Any reason to not just make buf __be16 and be able to use
> be16_to_cpu() as well as making it obvious what the data type is.

Done, in both isg5320a_initialize() and isg5320a_read_sample(): the
bulk-read buffers are __be16[] and the fields are set with
be16_to_cpu(). <linux/unaligned.h> is dropped.

> 	for (unsigned int tries = 3...
> Might as well make the scope of that obvious.

Done.

> Also the need to check there is an irq.

Done: probe() now rejects client->irq <= 0 with dev_err_probe() before
the chip is powered and calibrated, so a device instantiated through
the i2c_device_id table cannot pass irq 0 to
devm_request_threaded_irq().

The synchronize_irq() in the events shutdown you liked is still there,
and events_off() now also keeps the state and the runtime PM reference
on an IRQFUNC-disable error so a retry is not short-circuited.

Also in v5, power management is now runtime-PM only: the chip is left as
it is over system sleep (RUNTIME_PM_OPS() alone, no
DEFINE_RUNTIME_DEV_PM_OPS()), which matches the vendor and lets an
enabled grip event still wake the system. I tested that on the device
(probe/bind, runtime suspend/resume, raw reads and grip events with the
exact code; the runtime-PM-only behaviour over an s2idle cycle on the
device).

Still open (I did not want to hold v5 on these; planned for the next
revision unless you would rather I respin):

> For some of the corners of error handling it may not be worth trying
> to paper over them. If we have to reset the device to recover that is
> fine.

Agreed in principle. Could you point me at the corners you have in
mind? Most error paths already just propagate the regmap error; the
chip is re-run through reset + initialize + mode_normal on the next
bring-up, so "reset to recover" is the existing model. I am happy to
drop any handling that only papers over a transient bus error.

> I'd be tempted to use the __must_held() marking for the function
> rather than runtime checks for this.

read_irq_status() still uses lockdep_assert_held() in v5. I can switch
it to __must_hold(&data->lock) if you prefer the static annotation over
the runtime check; I kept the runtime check for now so the lock-not-held
case is caught without sparse.

> Not sure I like the getting two references part of this ...
> Go back to old style manual handling of the pm state for this one.
> That may also mean manual unlocking depending on how you do it.

Not reworked in v5. I will switch events_on()/events_off() to manual
pm_runtime_get_sync()/put handling (with manual unlock) in the next
revision rather than the PM_RUNTIME_ACQUIRE_AUTOSUSPEND() +
pm_runtime_get_noresume() pair, so there is a single explicit reference.

Thanks again,
Adil
