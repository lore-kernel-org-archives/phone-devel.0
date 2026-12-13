Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196847;
	b=3gQw27W+ekPA0RHFOBLOteBNpTlPgxyUFWNu5oqnWS3Q3nj+zpFbUM6SmFHOjSQSnbsC
	 E71JkDSKfHY32ZxjoYW1QgpthHsmuJtzBYFVJeIX3/YtGRTe9c0Ug/xC46kB8cHGgZQwt
	 sDov4wqwMUYe972MAtSPEnsKtk5xNweZ8FbF3BW9QZHEcdHPZym59nqC4MkbcpSiWugKt
	 TOMPBYOQnNQrAWoUsHQdXwP6LXx7DuAdrhd6MkQ1fDuV6adLyVPqBIzQNlyCDasR52DNq
	 oI50OdsjC7LmpztRnHumuDzs8oYnBgdWb2CzsxjxWWVbVlw7/ZkEJ/qWaibPx6wqAGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=yyeT7SNQENiqKKSVMWeTGsRtxNwWNrb8HDrd6CWmqAA=;
	b=pztmHys68eh5zYLXTSGLLIPCQ1NtjGHKT0R77CpMT8cs5CaDXp4ImqbB/JIkWOBVfxfm
	 2l3tydU9vOv5NrIVmuX5Aag7eabY6exZfLm6du80ouBX9ZtcMckcis+4sEczb1fovbeSe
	 2ptmldUgSgI/5q7pB2VlsYCu0nFWlp9KdQ77ELGc6/THKKboxG4LIWliBObfKhLp8p30B
	 rITyJTU7nwPZPEddiz2NSsPqulXtF5wMQjioC8Bhrpfc8VWzULxmXemKsh+BJAe+5y1On
	 Nz9oNkqdVvA8j9lC+NoDAyrPS4P6g/2CYVZ4ktDzZcyGHrx9rUgK36pifSyA798xq4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MPCBHi9i;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B7E9606A32C
	for <phone-devel@vger.kernel.org>; Sun, 13 Dec 2026 21:20:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B7E9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MPCBHi9i
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c55abbe80d3so459297966b.3
        for <phone-devel@vger.kernel.org>; Sun, 13 Dec 2026 13:20:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797196845; x=1797801645; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yyeT7SNQENiqKKSVMWeTGsRtxNwWNrb8HDrd6CWmqAA=;
        b=MPCBHi9iEsuTinGOutUElBTvP9jXOxSTnMInMR77baQGA/RYvzF052jSy6olakZNyI
         EyroSvSplIa7xRxJy/IcpcGy2G/cfxCd8+vq1MvEUy7rzH+5TiSZk6i2bUVdSMGxU6xM
         KRkaOn1/BH4i6/3QOsH+UxdEGCa4mvPeSWPJT4uJktAHYDw7op+s7zUYizhN3blCFioq
         YnbAeWfu+LYFlPniQStA69LPr5JNK9d8A1vtZv4TyTO/uY3yLKV38K0OYXFELZ/EFC7S
         LYWP3jRWXY+K0BC6IFVpj8eJp2nXJhOzW6BOEoGC+BWdT8gCZE0AzMI9GgmOcQ06GBEj
         Shmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196845; x=1797801645;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yyeT7SNQENiqKKSVMWeTGsRtxNwWNrb8HDrd6CWmqAA=;
        b=z2XD1+EWWBe+E9VUBXpR4KQYgOYQLBUOJkW+7EdIA4J7qb89HHluJ94wtr3/NZCbp7
         Fu+VZMYIVAs7WjFx1VCf2hpU19pT+va+gDj/vvjLFA5jq5jGi7nGl3Vtg1zjO0SjdSdu
         7dlnfoIqX9N4baYhPlm0fxmUM+kmiGwZxfJMnXR8ioxhfEtuh9w1mxwJrjAqTry3JoRo
         DAr2L2tqBD+PJdEk62wElNON5HFuoSGWrxWwaa5Fd4JfjMKP21ArltUMhj2Ck8PQSaPR
         CWvuBubbJPmQO68yEfQdTnQv1+jEDQvrSVRERwmSYIvaUeNV3Z0Bzv1XaVPl0FOSIfqO
         dcIg==
X-Forwarded-Encrypted: i=1; AL+hErFc7uf9fW/cXx1EWlSrN6Hg9IA84268YQtjgYwMok2zSumqOC5NFPEluQZO3KvJ20queXAcae3lGWIb5g==@vger.kernel.org
X-Gm-Message-State: AB4q+uGSzvHHfulxBhuif8GL+hP1SijfzksRUaM1tZ4VpEUDkgFV1lDH
	+5TcWZg/7cjtaH9ahXwfk9XYWRAXAkRvrtr7d2sznwBixnwIwSgySxzZW2vlDfVS
X-Gm-Gg: AZFdTZfMw6XNa7peHRhTNOESZR5tlT2Xc6hJJF80gN4v4WIgSxwfvJGVfqn8gk4aG7j
	NhT9oO2r668+IVnsvzF0SnBzd4/1CryuApbvpEbOPDuqHQXFLrJAr/WVDD9If/uEuWXUvAKlMg0
	AXbxJWtQSeVgJ7yrh16keG6wMjerim/rWqhq+tTFZxT/VRisMfaa6zXge8fLXCCBzA6fnY15pXh
	gRIUP5C5uUr9dk7FD8D8IpoWYJbTiETIoyy1EmprQAyL7e64KVtYFG8ioUEiHNd2D26BwVaLQuC
	vkBTfFAuf6YlakRUFOpfw7BtHHzfZHQ/A8Z4J1uQQ5v25D7em92pH/M3miESaY7ONp/23ZY0A1/
	qgKQKQuO00c3IJuLUAsbz4+BkDQ9EnKvaAuAZEZvnwojPOBTqBg+YcBSRzu5Mcw70Ck4KxA3Txn
	fs14w2Iy/8GDWScwMCL3MAt6p6HaXBckH8fcIxS5Mm2V1hgcLRROyJJuflwhhM/3+CyOWEAcFtQ
	fZDE9+pGZpcKQpE58qWaekuorwt2h9bzB3B88XLvjlFBnwrhjg2DNZOW467fFjw8dQkbCK+6Xy4
	Im/f7C6PGl2g/JKkfRCy69Zc5i2qISR/FA==
X-Received: by 2002:a17:907:1611:b0:c55:8df1:4045 with SMTP id a640c23a62f3a-c55eddfd289mr285507866b.39.1797196844338;
        Sun, 13 Dec 2026 13:20:44 -0800 (PST)
Received: from [127.0.1.1] ([195.155.168.196])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017a5a71sm99071066b.47.2026.12.13.13.20.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:20:42 -0800 (PST)
From: =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
Subject: [PATCH v6 0/2] drm/panel: Add Novatek NT36525 (Samsung Galaxy
 XCover5)
Date: Mon, 14 Dec 2026 00:20:38 +0300
Message-Id: <20261214-nt36525-v6-0-3f77e955d590@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/02Oyw6DIBREf8WwLoYLothV/6NxgXoVGh8NoGlj/
 Pf6SBqXJ5k5Mwvx6Cx6co8W4nC23o7DBuktIpXRQ4vU1hsTzngKwHM6BJFKLmmSgMjKDBTTJdn
 Sb4eN/RymZ3Gyn8oXVmGv74nGjT0NxqG+GhlAAozFeaYgURRo0LXtzOS3N4+217aLq7Hf+8b6M
 LrvcXWW+87p4Ez+X82SMqoq0bAMUQiAi6JY1/UH/SoFD/AAAAA=
X-Change-ID: 20261129-nt36525-44137b7180ab
To: Sumit Semwal <sumit.semwal@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 Michael McAllister <me@michaelmcallister.org>, phone-devel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
X-Mailer: b4 0.16.0

Add a driver for DSI panels built around the Novatek NT36525 display
controller, and describe the first such panel in the bindings: the
720x1480 video mode panel of the Samsung Galaxy XCover5 (SM-G525F,
Exynos850), made by CSOT. The board DTS of this phone is not in mainline
yet.

Three points need a maintainer's decision. I will rename or move
whatever you prefer:

- Compatible "samsung,xcover5-csot-nt36525" with the fallback
  "novatek,nt36525". I do not know the CSOT part number: Samsung's kernel
  only has the vendor "CSO" and the model "CSO_5_31_inch". I read "CSO"
  as CSOT.
  The module label was not read (that needs disassembly of the phone),
  and no part number is available from Samsung's kernel (only "CSO" /
  "CSO_5_31_inch"), the vendor firmware, or market listings, so the
  compatible keeps samsung,xcover5-csot-nt36525.
  The name follows xiaomi,elish-csot-nt36523 in novatek,nt36523.yaml.
- The panel is added to novatek,nt36672a.yaml and not to
  novatek,nt36536.yaml, which I named in my reply to the v4 review.
  nt36536.yaml uses panel-common-dual.yaml, which requires port or ports.
  nt36672a.yaml is single link and has the same three supplies.
- port is not required for this panel: it has no OF graph connection, it
  is only a child node of the DSI host. I read "Drop port" as "do not
  require it"; the property is still allowed through panel-common.yaml.
  port stays required for the existing NT36672A panel so that its schema
  does not change. If you meant to drop the requirement for both panels,
  I will remove the if.

Michael, the driver is now built around per-panel data, so the Moto G10
DJN NT36525B panel can be a second entry. DCS backlight and your reset
timing are left to your patch because I cannot test them here.

v6 is sent with b4 as a new thread, as asked.

Tested on one Samsung Galaxy XCover5 (SM-G525F, Exynos850) with this exact
code: the driver probes and the DSI panel is brought up. The vddio, vddpos
and vddneg supplies resolve to the board's regulators (1.8 V, and the
+/-5.9 V LCD bias) with no dummy-regulator fallback and are enabled on
power-on, the DSI connector reports connected, a backlight device
registers, and the display pipeline enables and scans out without error.
The Moto G10 NT36525B path is untested (no hardware).

An AI coding assistant (Claude Code) helped convert the vendor init
sequence and draft these patches.
I reviewed and tested them on the device.

Changes in v6:
- driver: on the power-off and prepare() error paths, assert reset before
  disabling vddio (previously vddio could be dropped up to 30 ms before
  reset was asserted)
- driver: use mipi_dsi_usleep_range() for the short 1 ms init delays
  instead of mipi_dsi_msleep(1)
- binding: unchanged from v5, carries Krzysztof Kozlowski's Reviewed-by
- Link to v5: https://patch.msgid.link/20261205-nt36525-v5-0-8c3f07ee3311@gmail.com

Changes in v5:
- binding: no new file, the panel is added to novatek,nt36672a.yaml
- binding: compatible renamed to samsung,xcover5-csot-nt36525
- binding: supplies are vddio, vddpos, vddneg; port is not required
- driver: per-panel data selected by the compatible
- driver: devm_drm_panel_add() and devm_mipi_dsi_attach(), no remove()
- driver: include <linux/of.h>, drop <video/mipi_display.h>
- driver: generic Kconfig text and comments, MAINTAINERS entry
- shorter commit messages
- Link to v4: https://patch.msgid.link/20261120114100.978148-1-tadilhusrev@gmail.com

---
Adil Hüsrev Tepe (2):
      dt-bindings: display: panel: novatek,nt36672a: Add NT36525 CSOT panel
      drm/panel: Add Novatek NT36525 panel driver

 .../bindings/display/panel/novatek,nt36672a.yaml   |  70 ++-
 MAINTAINERS                                        |   7 +
 drivers/gpu/drm/panel/Kconfig                      |  13 +
 drivers/gpu/drm/panel/Makefile                     |   1 +
 drivers/gpu/drm/panel/panel-novatek-nt36525.c      | 514 +++++++++++++++++++++
 5 files changed, 587 insertions(+), 18 deletions(-)
---
base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
change-id: 20261129-nt36525-44137b7180ab

Best regards,
--  
Adil Hüsrev Tepe <tadilhusrev@gmail.com>

