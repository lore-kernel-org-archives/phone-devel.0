Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376286;
	b=VU5rroEiJB89qbiDaX7qUY1kOOFVc7z4WLN80uNG9+73eO+vFMt/sLJ4GLq+iBdVWcYM
	 YlXhOBfwKgKDSq5ZlkhPioq//RhFhBadqdgaxEoSBvark/eo7ShQ9PtcOfqIyvR+QOyLC
	 okUDtz5kDhULdwxV9u1Z1CRgjEQRB8Sv2khVVPMXU5wuEzzuqb1jf1pdjViQivI7LhB9Q
	 gWktmtrts90Qu2PER6E94I2HWTJpAKSP3z5NNB3zAEPnSirSvX7ALPRcvUb8r3gjZImNd
	 6V14SRg6Bs9ggSVuDG4p8q4CfYm5g72DVxl01XwOArVfYNBdZVChEYwH8YvrgjgUS4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PL4m4Is6axcFyg4lnIywXFtP679EjUWtzmFkfX5YpaA=;
	b=i6oZKBP0ALN/XfEtygDnaHdUMLXLVPx2XQpCeh0x9jo3XMWQDgafMnV55SjkZk9bNB64
	 UeFI2ri3YavEZukcmsM4qz5GKkZnkOgNyLjPJ6XFeEVxbBzQl1w5BybKP6FUwKNHkUffG
	 yoGdon9eYKwqsXlVj1+q/FaUYyitaTpBd4RF1ujSeAymKtw9s3Dd4AGwCVNvUZYEWKJFY
	 d/v9QcaFpRyrI9LfQLpxW8hOr4iNHbLh/Fj2qxzw5EslcwHjaIqmhVADhCtjzuoqJOtvK
	 STtZsyyPifRhBX7mIZArXhwn9ylR/k/OgUoNAJIJQ7wJRaKt3hMrqRyfkwW5g+IqoAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fHD0GPJH;
	arc=none smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8283606A31F
	for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 23:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8283606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fHD0GPJH
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3b03b687d6fso12050741fa.1
        for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 15:11:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797376284; x=1797981084; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PL4m4Is6axcFyg4lnIywXFtP679EjUWtzmFkfX5YpaA=;
        b=fHD0GPJHZMPbRu81MD7YlQXDAMsW/dNkNC4NK26bohNHtD35vHbR/Ppjxq7ZOKv4oV
         tIVO3ssUZ7PosyZhbB4HMFssICMlGu57ZbvGQCeAxQyyTbBNXmKq4haeQ0Sy03MEGGYC
         H/PE5v/VkJlvC+PvoR8LsoIs+SqsY1Igc6IEvSE1dZT3RaNlq2yPKR6aAsaeg6IWKYR4
         WZzxPI4+QU6QRzXvbkIGqATiyGD5NcgRPS5eljRedChC0LDha3M/Svm6k8n8Lsn/k7bb
         gFV2E6FZug95MzndvbEHVlCicsggB8DfX5mI0lMCg36LigPaoqU0mzXnKx3fv1ZrdqTg
         quyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797376284; x=1797981084;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PL4m4Is6axcFyg4lnIywXFtP679EjUWtzmFkfX5YpaA=;
        b=LE/bq1AOWRmz5POpg0A5pilDRrk9SEowR9OLtUj4qiW0exdTi73ylqZK0/dULJmfJw
         ssDfgORuWWs9DuW3stV3AoodGZeZaj608ML5dAzz5dcaso/fig3UCIclOU8xIcyFMOHK
         aBjLdMLRHhoCBT11MNkk44FRRcKDF4gRhFPFAc3sGp2AAqU/ja+RMx/m+U9qkaYCZeEx
         Lh6qRb6xO2Vu9QZxXhG5YwX7NdMj6TQID0mXf6CQfARIeslsKX7KY25z+jERjGoFOz0e
         AYfZzsBROahvnUANI1VU8jBPJ7GmvvmswfMM8bkLewjPziXrUW94h+cf4+7Ph7aMZnXD
         tNvA==
X-Forwarded-Encrypted: i=1; AL+hErE7G1oPtKubpxdp2CBtNtGHGJCEweDzULPieyLaNLSAzfR/v2vqdgZ+f6f0lBs4hchFno/051rH/04tIg==@vger.kernel.org
X-Gm-Message-State: AB4q+uG3+oRDVSQPoAt3QA439q+QbMpE+0gF+CdNx39PwzP9q3JLSFPb
	9G7qomxCMiNWLtvW/Qt+1c0omrHeBNAk3ubSDmdsMInOSyaoA13YjMDB
X-Gm-Gg: AZFdTZdLiLuwZpDnVuU9lQLpsa5V3vRsthlNxKdSLIVo5Q+pvy1yBUNvGNnb6ZWTTzt
	PLfmqO9J+NAsie69yskdc4AoyoRELEjQP8FkHxTRTjkHmYpO9wLoZp7Ut8GaicwdELvI8A2Vnes
	WIatnDoBCTnCuVeuQxL5ZFnYewHcEgfbnOjTwfTEXjQMbbYZAMAVBcXxMoeMbMXLvw79td8h1Wq
	wdCzsjaTgFYgJe4gQ9bfJ1CSTpVrrrFsHcpi+oOm7X0by/lC2hDY2KT74bm1LDFU4T2Ai6SVzVj
	GwY8cPSjTGHYbztHPy01Y0mSyp9/1HPBmXQLONgC9LYKZm91EHF8mjCv6CTG70Rnd5jarWIrq5i
	lusw8HWATCKI5pk9lUAwLYgAbWZex3iaCqJhI3rf840/F2plf7U+VDf9kGJMzDw1KEFxtCDSoYF
	cauAd0KGBQWMe054Wq3RpNN6jD0yMtADeWeCjuUEoM5BHFep5EzvN1VKFU96rt/FfpQe/6m50Aw
	i5uYI0YaGHr3nODBa6AlPVLujPDEmAoeJ64ZchDjPJakpYfdVSCRWL4t6Ajyqx9Y3V1rQWlcotF
	2P7nTJThZ9TRk6cvNfKS03ZAHxVyOLxSSqBvpvW8YRtUDUdurvewHiwAhPMNS9buABoh0Wazcy1
	axSSnaqjPgoDff3Y7MDJn3E25H6280m4yNsekA3df53jL7TxaGKThFXwM4AZD5yE0POSqLJ99X9
	lkhoo8V/65jjcDhTCu4YK73IdX+FsKDgW3lJbbjOl2Nc8/IQ2XoP16Mgdrw0IiAO/tunpmPIW3O
	ko=
X-Received: by 2002:a05:651c:1991:b0:3b0:1b49:ae07 with SMTP id 38308e7fff4ca-3ba09845a38mr672761fa.28.1797376283566;
        Tue, 15 Dec 2026 15:11:23 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9dee80fc3sm1746431fa.30.2026.12.15.15.11.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:11:23 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Alexey Minnekhanov <alexeymin@minlexx.ru>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: David Heidelberg <david@ixit.cz>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: [PATCH v2 0/2] drm/panel: novatek-nt36672a: Add Tianma TL062FVMC32-01
Date: Wed, 16 Dec 2026 01:10:16 +0200
Message-ID: <20261215231018.168707-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Add the Tianma TL062FVMC32-01, the panel of the Lenovo S5 Pro (SDM636),
to the nt36672a driver. Init and power-off sequences and timings come
from the vendor device tree.

Tested on the phone with the driver from this base built as a module for
a 7.3 kernel: the picture is right, and screen off/on cycles work with
no DSI errors.

On msm the panel needs Alexey's prepare_prev_first patch [1], like the
other panels of this driver. The series builds without it.

Changes in v2:
- Patch 2: add page switch helpers like the ones in
  panel-novatek-nt36672e.c and name the pages used by the new sequence
  (David).
- Patch 2: add a comment that the vendor sequence turns the display on
  before exit sleep.
- The commands sent to the panel are the same as in v1 (I compared the
  command streams), so the test above still applies and I kept Alexey's
  Reviewed-by.
- Link to v1: https://lore.kernel.org/all/20261214143351.94173-1-gabin278@gmail.com/

[1] https://lore.kernel.org/all/20261214-nt36672a-prepare-prev-first-v1-1-4d9a19fa9608@minlexx.ru/

Andrey Derkach (2):
  dt-bindings: display: novatek,nt36672a: Add Tianma TL062FVMC32-01
  drm/panel: novatek-nt36672a: Add Tianma panel for Lenovo S5 Pro

 .../display/panel/novatek,nt36672a.yaml       |   1 +
 .../gpu/drm/panel/panel-novatek-nt36672a.c    | 171 ++++++++++++++++++
 2 files changed, 172 insertions(+)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.53.0

