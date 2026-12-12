Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797105860;
	b=iMR+DxU2f4dHO5XdcxSEyfct7jA3nyLogTIyKTfqoNFEzcFwFTgll2lw055FGANfp6U0
	 pvsjTJ46zELPPPmzUXBzgB4aaCY/eCt/JzoLDabOF4whuX+4F2xm1UkBQ+5uIcct0JDcb
	 NwxdS8OjrrU7QRFCFyf9//0xNnHZiD7Qj5z7gK2cgyyjeWbZoDcjZ11rKtwq8QtaQncjU
	 l3YDo2ciTggG575V+j6inTU1dIM1lh9EOOMz24oNISBc57K5Jnm9ZnWENeHQdMXSGWFJ5
	 mLH/kubF2wJeTri7v/qCj0uRI7WO9BTzOdioTTR3aVgjxckYiPleEamOVi/Rm0SM9VA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797105860;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=B0XWtgr9ncZekzfeCXwFLWF5dxPPrKvFOWkRB7jIRow=;
	b=B1aJ1Sp+Q9FiBCb8IS1qmnaML3jSREMk+UMRXxGLrgABqxa19O535a/+bSZH9RqVLcgB
	 ah9edL7S9QjHfxgbFpNHhgAPYXhi4rP7mrj/HyTatxaChu+BEQvm9Z+yOmAY0Hh6fdo+t
	 cjeOfVI6eM5fJBj0HStqnOgOgBcmppz3yWCSXlH+HK4CmOWyKOiijkT4E0UHm7XzoMc37
	 XTpODLBWOZcEdtL0tyrh/UVFwXaQugeXaEPFUFoTHGzg28RN9TqScqsU32Bg5F9L3Rmgo
	 zPslgnAgNxIxX+AIcYiir7YNCcFR9I04aTCZZRPqWvHUes5GG+kVRMBOTJ3mYl8afWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WpoXXIu3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5CD6606A31A;
	Sat, 12 Dec 2026 20:04:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WpoXXIu3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797105860;
	b=qPPm4rUdtWZ2cWYk0/7WxLJQrDnJ52VPh5WAZIp/Kt6MaxC4OX2u0YOFySi6HtodZZJF
	 PIFDQjUabVKWREZPf4szye2irNPJX1KPrMlf4vuiZwmhsulhr9KljO4Y8G+Fmq5u0fAWe
	 FXQ64WkXi5PgP+tUfK0GBYNugEHJJcKKrfMBZMADkmVneDx5qrolEkQz0HvrRF6I2d3yQ
	 3zKp+KtRBmft3ypIxFVk3GpalTwF0WpyfMM+tSo0ZunRQP1ybilnP84ArpyOQ1SxbS01c
	 I9RvZKq+XMEaF83VUpBy45CCbjQvvUXnoPAaDKrmo/e3LjvzrvE7rQHupogFaumIJfg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797105860;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=B0XWtgr9ncZekzfeCXwFLWF5dxPPrKvFOWkRB7jIRow=;
	b=yib0hEakk7tScjvtcLP2IPhq9fb2P/r5UaSZ/NNM8UkFD0lHvGaP0P2GnMk/QTxiIEMX
	 b1YBmJ5GeEnc9lsVMB+EaHzlgdGrZB7TA8VgUg5o9E9P8iKVlL5LMH+FTqXHJKY4Zsx+v
	 WXCQ4qf4eNgo+MV2Fb/Z2BViq7uBgm+5n8wwnNAbXPlGQXKO7FcYr8/s1kFnfp0slW+S9
	 EnTtBOFZuuuspwWnR9GOpy/B/zVQ4zisOEeN8SmxwUGSBy3Tnq0c7JfMFtx4pzubU4uIN
	 d8n/iFnRzXsSpgFCqfhuJlbIR5ZKdM3fPhNEUpZZC9/xi2FSpS0wA+b0rR78Qkp82tA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 118821F00936;
	Sat, 12 Dec 2026 20:04:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797105860;
	bh=B0XWtgr9ncZekzfeCXwFLWF5dxPPrKvFOWkRB7jIRow=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=WpoXXIu3ZTLdTticR/DjTT5jgT2Pp/JqZG5Osj7nhf0JRioOujB2l1WRoq8dB8Pcw
	 F71b2CSD4kBdQFuqP0WwKzzD89hfqQHcOSJUy7KWb/cE2xYr21Etc0Ea8skEFV1bc8
	 JBKtBnOqga87zHudJ//3n29uoDEobzdvRoX9c1+as3X1PZipxQ3VAXwZrUmGBUgdjf
	 TKB4d6KSRr1G+eB7BLBIrHmoRJZEGSARmUrl8speI5lFt1ugJbPQa3sYyG248RkEt2
	 8DmzbYC5wLpwLL+MiCbl1oWf2lqCOh2djFW5QPy0c853jIfHvC3dsK2FrDz8KVr2Zs
	 6IB3ykLQpOBGw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5E33A5304F;
	Sat, 12 Dec 2026 20:04:19 +0000 (UTC)
From: Vasiliy Doylov via B4 Relay <devnull+neko.altlinux.org@kernel.org>
Subject: [PATCH 0/2] media: i2c: Add ON Semiconductor LC89821x VCM driver
Date: Sat, 12 Dec 2026 23:04:05 +0300
Message-Id: <20261212-lc89821x-v1-0-6cf5f1e1f5e0@altlinux.org>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMUQ5AMBAE0KvIfmuybUTKVcQHa7EiSItIGndXf
 L7JzATw7IQ9lEkAx6d4WZcInSZAY7MMrKSLBoMm19rkaiZbWKMvRYhFTDKyiBDrm+Neru+qqn/
 7o52Y9ncP9/0AY4SeJmwAAAA=
X-Change-ID: 20261126-lc89821x-c0091124c800
To: Frieder Hannenheim <git@fhannenheim.net>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Dave Stevenson <dave.stevenson@raspberrypi.com>, 
 David Heidelberg <david@ixit.cz>, David Sultaniiazov <x1z53@altlinux.org>, 
 linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, Vasiliy Doylov <neko@altlinux.org>, 
 Vasiliy Doylov <nekocwd@mainlining.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1928; i=neko@altlinux.org;
 h=from:subject:message-id;
 bh=JVQpdth3jonoXzdnZBfkR+huft3542dxkOrZSLeZvQY=;
 b=owEBiQJ2/ZANAwAIARqnoh2z/c/oAcsmYgBrHajCdTgLjIClA0wF8+h/8JqafRCISZovX1m0x
 8EKIxCXATyJAk8EAAEIADkWIQSoUhUyqEiYsiHywZ4ap6Ids/3P6AUCax2owhsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQGqeiHbP9z+hpnxAAmkM2MGQWwHFKc12KaE2H/DA60OhsSME
 NOFStRxhoVL/GmBLFsZ6aRfOIHlhUkwqX093zQ42caBUyBd2WiUMaVQs6Mc4i/lOZN/YMohgTi2
 zPnenUkDUYV4GRfOswZHl8KxK9NYNwMJ6ul8fuQcUS2OhUqBc5ImzJoWbZMmTBEgC0najgzzw9z
 OgvQQB/TGXGHg+Gbmp9kyUI3d0p5W/HPwdJPngAoeq89NlbwJkyyGIw9rOQwYXSZyKkFRHeB9th
 9kKtRi58G9XEo6Olh+FpDXJlreBGe3ChPwv6TeVKrB9NBN+fV+oLwjsTr3Nn9K2HmUrFDF1Ue3V
 60SEOelwKYCDSlIokQLhxZgL0TUAcjkH5/EBaRQQ2BbldUYUL2tR9DmV7JcpVWqi/Nbz3DCWN4i
 3kfw1C0yif1rGuNu6iE8jyH5m2+y0txE0tlVYjcxmCD4sLTjRGm2u7ThqWvTWXHFI1hIG5QKQgJ
 pwBvlXaxNpm1NNy8x1vnSZKkRc4n0gHtOONUW+0UBcoo4fOgzaJQ3xbbUz5ht2NvHZUZHDCnVeg
 193sXG935nnboldRplIzA2tjhPydeLdiQ3CPmUwgHK/XgiQXTmHIiLQkJgsF3kluBsG7tADNMFi
 pCN0/FMcFzkfhITYb4U38ft9d1r3BwuIlz37q2EYXXhpuRXIPi5o=
X-Developer-Key: i=neko@altlinux.org; a=openpgp;
 fpr=A8521532A84898B221F2C19E1AA7A21DB3FDCFE8
X-Endpoint-Received: by B4 Relay for neko@altlinux.org/default with
 auth_id=966
X-Original-From: Vasiliy Doylov <neko@altlinux.org>
Reply-To: neko@altlinux.org

Add devicetree bindings and a V4L2 subdevice driver for the ON
Semiconductor LC89821x family of closed-loop autofocus voice coil motor
controllers, supporting the LC898217XC (OnePlus 6 / 6T) and LC898219XI
(Google Pixel 3 / 3 XL / 3a / 3a XL).

Both chips use Hall-effect feedback with factory calibration stored in
on-chip EEPROM and share the same core register interface, with the
LC898219XI differing in chip ID, standby release sequence, and 12-bit
signed target position range.

This series combines and builds on:
 - LC898217XC v5 submission by Vasiliy Doylov:
   https://lore.kernel.org/all/20260411-media-i2c-lc898217xc-initial-driver-v5-0-c71ddcf40bad@mainlining.org/
 - LC898219XI driver work by Frieder Hannenheim:
   https://gitlab.com/sdm670-mainline/linux/-/merge_requests/13

All review comments from the LC898217XC v5 thread (including squashing
the MAINTAINERS additions into their respective patches) have been
addressed. Krzysztof Kozlowski's earlier Reviewed-by tag on the
LC898217XC-only binding was intentionally dropped because the binding
now adds onnn,lc898219xi and updates the supply and hardware description.

Signed-off-by: David Heidelberg <david@ixit.cz>
Signed-off-by: Vasiliy Doylov <neko@altlinux.org>
---
Vasiliy Doylov (2):
      dt-bindings: media: i2c: Add ON Semiconductor LC89821x VCM
      media: i2c: Add driver for LC89821x VCM

 .../bindings/media/i2c/onnn,lc898217xc.yaml        |  59 +++
 MAINTAINERS                                        |   8 +
 drivers/media/i2c/Kconfig                          |  10 +
 drivers/media/i2c/Makefile                         |   1 +
 drivers/media/i2c/lc89821x.c                       | 411 +++++++++++++++++++++
 5 files changed, 489 insertions(+)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261126-lc89821x-c0091124c800

Best regards,
--  
Vasiliy Doylov <neko@altlinux.org>


