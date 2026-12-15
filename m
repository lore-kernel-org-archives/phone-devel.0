Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797354280;
	b=zVHbgM4OCMjGsrhkRnFSgSeRg10f5QIsPZisjGNMzebmwBASx5r6Rtpuf7uGu31rDpWP
	 cUMhnIVISrA04zL+BdWKiXAOEfD+kLyOP2UI39GSGsVpPREf6UuwBbka9Erhkd9RkU31V
	 CxOiFBO35fdEN9dJee8Wzr3ypmzTb+uDihmlVZSRdd4ZUwtphfTrkuSY4JbIWwwFNhrOk
	 gwTqscD5j9wxk2wAReb0JJHv13ta9K9mcReVFASsT6jde9i0WoFgVExSJlKgbAuu5h8kl
	 ZODDET5PeCZtvcshVRdUfPgucADWVp2+PSH4nZ2/HSXdw5j0j4taqcUj32uBRFR95iA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qj5WBp2kBofjEtUM0SBwqTPbLuX4Dblc4eUKcFd3sQc=;
	b=xrbfJ5RMQaD/p5RwxQ79uG2jwGEnTMmVLx7kfxADDGsZUb9mVJ6BReU6vw2nJK2gRA/G
	 cpdisgTCsBKiI/ccMG4zuR4HlZFTwebZnbh435SNopGJTNt/gXHfMATH/7+vcd63ez9my
	 mmIIb667UBhme/TiYO1YT5Vvf6CyoTKcO95rySibbAUzOFf+zWgLRp0R+4nHp0CpP1eU6
	 w8VLP0PpXD5hFusogfp69Lxzr/ascTUvF4dvs1KUczWtuMfMR625fRw1lYmUh1BWx93wc
	 8bpxGzqpuSRMVYamj1xHS0v0Ot2LO/bu22oQhfJn6p0mrK0noyMj7mTJqwXNwRsYwKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sclNsfLT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10498606A324
	for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 17:04:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10498606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sclNsfLT
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b5f67966adso10213937b3.3
        for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 09:04:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797354278; cv=none;
        d=google.com; s=arc-20260327;
        b=pTPi7xT2Vu2XbVufefnjAzUCE3vwghXZH7Bmbc0dmV/yrfrGZGQWwPlXfzexJ9b03X
         8bcV5KRkzP6sGzliiXanlRpv7MX4L481az98nrMEsAACIo9O6l36hPkDI316d5OFMccj
         fSvAf8FVPk/3J8Y0Cpe1XxR0kpasi6j2gYA+KnVbGFkgEtllfeCALvmzkyRDJKZ6aD6t
         ADI+LwvondsPiGlto5OGQuqcVBwjTV+p51Ij7mMrDQ0hCFx+my9wfEpeUdRxBaI4AGUS
         0LVmSwbXwyNiu+LTFz7L88ivJC3j+JZ29m9/foNSSbBI8XKxAy8AeVM8XJxuI/mjooAL
         /xEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qj5WBp2kBofjEtUM0SBwqTPbLuX4Dblc4eUKcFd3sQc=;
        fh=a1r/pl+bYxM8NJjFXqxi9dBUFQpJ7rTJEnM3GiLlIPA=;
        b=ZgAF/9Aropue9o4RoakcI7GuHWpf9ZcUTp+ixu8vAZfb0pFtyjMFu9fqreCDvUvlRw
         osNRsQJ5DdJEuiFm+pV+Wt8tfNjetFYjjgLMyGaGmOb0FT0KudsgUjkdALSVIRxFXoYj
         pwfhgGlZq/WcbelMSXsMM9uWoqZCptqPmY/f+A34MO0GsDF5LvrXjW6iWlesVQfIHyl3
         HOa0W3o44IH0gcS66pOzJg+J4DAO0+AJvl19pfhjG6dInXfQ8eV+yurKGXSABa+LIRf1
         wXr3OzDjVWYCF2pJhwjtaXycpOOy7ChBXEAJRTLu30ty8msY7chAyYKGr1Z2CBEfO5bZ
         5eYQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797354278; x=1797959078; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qj5WBp2kBofjEtUM0SBwqTPbLuX4Dblc4eUKcFd3sQc=;
        b=sclNsfLTGWcWAzy5On1oUZhSucUaSrd7DEoE/TFXSZTwPqE2dwhz9bvjjKuLeVGAL1
         TPPrl3d1w5B8o0xVxcg90qzE3iDGeH5YtNAFzNO1xv5vQd9WxWTqYipVfzygz48TGE+u
         adY0jfRXf4f+0ZVtAdjIky9j83opudRLJSzquUzh3m/NNjTfcDCHF5Ch9S4PMFq9JTYF
         CEqrV2nOMv81FC5/DLnzt9/6TPo/AZVeojLG58aczOm871j89eltY5ABddt5pF8RVt26
         +JMLdI3QXtxid0+PfO+jzDJkJkcASmAtWVnbQAKC2vn/NyTtjnYMCO/I5RqPynjMrm4u
         Rtvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354278; x=1797959078;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qj5WBp2kBofjEtUM0SBwqTPbLuX4Dblc4eUKcFd3sQc=;
        b=uMZCryUHrq/TfF/2bohmWOsySHe8UVZi2Jdrgj4m+1fsW7aWs+wpUvHVRRRJJUQfvD
         LpOQdV618YbUw5tYaWyt+VTGRW4TVkIPjm4khAV1ttz89/jucRXHaqTfJXskLEy8zIGP
         G+6F/PURxHcHTDUTKy1aps+mm1yh83yBCyvYdNil4saMY8McnAP5QaLoe+TLgGNtauP7
         XRamug2w2Zk0Ni2vvhcHp3BbOfJfMeD803gRWYOg+6XKBlQT2quncRbsdEUURONftxx8
         TC6VAqpn0m9iYgORZ6D1J1O/o7q5fxoG//S34kE0gZ2gxgSIXutL+hbYI6OdNGjf+Wrb
         /sGA==
X-Forwarded-Encrypted: i=1; AL+hErE8/e5sC5YEoKOfU4w8LCTjN6Go6+xn0/tRYoStqtxjaaoUPzACy0kV466RS756C6bqQr089d9JO+U+SA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHFkzMDX009yXjlaiIGQ8KUfQinhP25YS0VP1nRh3gLVlXv4mVY
	/CHcB71jjCVrK9CNwFKL6rgB5vG6gDJf+8waz1cslo956RYhrdRhPJdFJTZWvchtUCEsFQpJiWJ
	VN7sOAISGidMEJKr2+PZ+gBwQacjAtD0=
X-Gm-Gg: AZFdTZfOzkRUAJAv0JMbq3OmtKVagxYZjMny5gyzhSKP9cksyhvui6rxoo6KTGKkYsV
	Lyzh9/Hp7430qkyhfAe/OBxp8C1pGUKuUr+o6qgZxI+HbCRQ4vU1dl06XFzCvBbDw7xFfbOrlYE
	w3Z4v8oxy25l96fxnj9FT3X2fz+Av+lFNEZj02vJUYZq+vT1SJz3QHxgkB2mRJPYsORriZMKZy0
	9xbc98KtCAJHUf0tQ1qj0TQR9XRBoz0ZfsyVZHrfVcy+YpO73nht/Mv5UJVk/V+W3t/un45HZLQ
	jCGJk1Sh24vfe7sTfbYzaGLCnR6tg/5n/nIDuW5PUEEXBkhzG+Nux8NvUFfsrK3ZGwlna8hhgAO
	jt8p465hK8v57CqvPJ5NHL0mneC2atU399/9WNtcvlSTsbwsM9nelYSGQgXVEfuyaqfDMU+tBN5
	Oj
X-Received: by 2002:a05:690c:c511:b0:8b0:aba3:a3e2 with SMTP id
 00721157ae682-8b7778546e7mr48112107b3.37.1797354277871; Tue, 15 Dec 2026
 09:04:37 -0800 (PST)
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-aries-camera-v1-0-88d84cb310dc@yahoo.com>
In-Reply-To: <20261213-aries-camera-v1-0-88d84cb310dc@yahoo.com>
From: Akari Tsuyukusa <akkun11.open@gmail.com>
Date: Wed, 16 Dec 2026 02:04:28 +0900
X-Gm-Features: Aa3M54rk5l6nMOUW4CJ6mig4X6vRR1xDCKpM_QUr0cxnu95fanPyG0kI2o5r1WQ
Message-ID: <CAKr_iV4fwV_4o3d1B6RKjAY8VKZ2TukDk26uFsVfpp=E_Mdkog@mail.gmail.com>
Subject: Re: [PATCH 0/6] Add raw camera capture for the MediaTek MT6983
To: venkat.yadlapati@yahoo.com
Cc: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
	Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-leds@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-media@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Venkat,

On Sun, Dec 13, 2026 at 5:39=E2=80=AFPM Venkat Yadlapati via B4 Relay
<devnull+venkat.yadlapati.yahoo.com@kernel.org> wrote:
>
> Raw capture through the SENINF CSI-2 receivers and CAMSV DMA engines of
> the MT6983 (Dimensity 9000), the HI1336 rear sensor and the AW36515
> flash of the OnePlus Pad. The image signal processor isn't used.
>
> I used an LLM-based coding assistant to help write and split these
> patches. I reviewed every change and tested them on the OnePlus Pad.
>
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
> Venkat Yadlapati (6):
>       dt-bindings: leds: Add Awinic AW36515
>       leds: flash: Add Awinic AW36515
>       dt-bindings: media: i2c: Add SK Hynix HI1336
>       media: i2c: Add SK Hynix HI1336
>       dt-bindings: media: Add the MediaTek MT6983 SENINF and CAMSV
>       media: mediatek: Add MT6983 raw camera capture
>
>  .../devicetree/bindings/leds/awinic,aw36515.yaml   |   72 ++
>  .../bindings/media/i2c/hynix,hi1336.yaml           |   73 ++
>  .../bindings/media/mediatek,mt6983-camsv.yaml      |   68 ++
>  .../bindings/media/mediatek,mt6983-seninf.yaml     |   85 ++
>  MAINTAINERS                                        |   22 +
>  drivers/leds/flash/Kconfig                         |   14 +
>  drivers/leds/flash/Makefile                        |    1 +
>  drivers/leds/flash/leds-aw36515.c                  |  392 ++++++++
>  drivers/media/i2c/Kconfig                          |   11 +
>  drivers/media/i2c/Makefile                         |    1 +
>  drivers/media/i2c/hi1336-regs.h                    | 1026 ++++++++++++++=
+++++
>  drivers/media/i2c/hi1336.c                         |  470 +++++++++
>  drivers/media/platform/mediatek/Kconfig            |    1 +
>  drivers/media/platform/mediatek/Makefile           |    1 +
>  drivers/media/platform/mediatek/isp7/Kconfig       |   14 +
>  drivers/media/platform/mediatek/isp7/Makefile      |    3 +
>  .../media/platform/mediatek/isp7/mtk-isp7-camsv.c  | 1036 ++++++++++++++=
++++++
>  .../media/platform/mediatek/isp7/mtk-isp7-seninf.c |  395 ++++++++
>  drivers/media/platform/mediatek/isp7/mtk-isp7.h    |   21 +
>  19 files changed, 3706 insertions(+)

There is already ongoing work for MediaTek SENINF and CAMSV support
(targeting ISP 3.0 / MT8365) [1].
Although MT6983 has newer ISP hardware, many parts of that series seem
useful.
Have you had a chance to look at it?

Also, AW36515 and HI1336 patches are not related to MediaTek camsys
so they should be sent in different series.

As someone working on MT6589 mainline, I am happy to see MediaTek
support in mainline kernel being expanded. However, the recent volume
of patch submissions (not only yours) is exceeding the capacity of our
busy maintainers.

[1] https://lore.kernel.org/linux-mediatek/20250122-add-mtk-isp-3-0-support=
-v8-0-a3d3731eef45@baylibre.com/

Best regards,
Akari
