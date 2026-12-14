Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258847;
	b=uf+dogSrVsqiflvmZAo03gyfIM/Bu45mK6QCnoEXMy6OdyOt1U1EpqoGUWNbRCWVGV1n
	 knYb1gjkDBByO2uqOXuyC8scggUrULYgX/fMycgucFnkOtF35WKdZGxmmhUbOB6tjLgqt
	 FhLiGz3R/T7QkqSZ0XycrI4E70e4TnbrZsgbnLjlYjIJdxDlJE1BS9/FRxlql+wIHVvFb
	 Co+5jzNw3hmQBF8VP9fM31V2vvmh7MTbM/0UxWfW7s1qTU4cS3b5mCNSyVg7uPTZbRLfa
	 0kSyYAc1LyxmhYkK+hEAOUvPuC7Pxhieb9A9goqFxXoqKNLabISiaWume7ptKSbh7DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ul/Xo2BmkRLiWZlmLv1RlC0QmQwnvmyq6gZosn5RGmA=;
	b=UoA+YX3oq7xe6QuJGLozmd9WnlEOXAdLdi4fDkzHmKIbTIq39pIKMywjR4DH/yLwv5xA
	 VO7bdYJFC9BwhDFKOAg5wMSvzsD7dStIHcbvHhYkHaSXMULP7UA5sObke5C1kbIUST9qy
	 +ssd2Bip2JJvv56usSHlJc/k6v6ubhe0TQImdmKerNxAS5Sa8vmuRdrjJqa6PxN142Woy
	 6U4iin+sLRjCU8odsELr7Gi/fmemm1M7RrAg5Jui2X+S8JOiPxiIbM9AJLjJxco6II18h
	 oN1s18+aIepu4wwPcooQ+F1LlkFCZTSnP5PbXwsPnaDceYDY1+KWrLeXBqmkwlU0YJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UxUhwoQV;
	arc=none smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8721606A32D
	for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 14:34:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8721606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UxUhwoQV
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b02ef6d3fbso34605661fa.3
        for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 06:34:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797258845; x=1797863645; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ul/Xo2BmkRLiWZlmLv1RlC0QmQwnvmyq6gZosn5RGmA=;
        b=UxUhwoQV/QctIIIm5guxE0gTVBxO8OQL4LFKx6UfcjOvJn2l9kcvVrxKn8Di64a075
         qn0tyB/cGbmL/qgbdMn6Iul/Q99hdEcs41zQdlB1fShNbVTSfmRShshlJetdTGdtHU1f
         J3hnxaQUwYCMbCQ851Chasv7sCtqgQpuIE36bErieVCLVKJWDErTkZM6HOFvWsSg7y07
         VFUNrIkE+3DwOB2uCoqpRtJSV5aGHqoeqAgSftVZxxnuamO93CQSwsX/cunSoeZ/Rfxq
         7rSqdyN1DeZkpWFVF/4R7g5RrRwreKNcG+hN5uFjbWYSu4OoZFfyqZIrjM/O8tLQmCua
         wbpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258845; x=1797863645;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ul/Xo2BmkRLiWZlmLv1RlC0QmQwnvmyq6gZosn5RGmA=;
        b=iWaIpJ9sBQMCFwXCaotnltEWAlWjJz7EY8Be+K8vFyDHX+aSxwmJBeNFFw28CFqiLA
         xqOcv+nlcO8bqJ6dCRW+Wyr0x4KGinjlEtHwh4MrYDtVLlO+JEzK20gOR3A8kptMBmg2
         R0CkeOvSOch7T0+i3ypdKIWAfWvFkRtNRrKsN7V3j+2DCmG50OuqMFmyq7OdgYHyRJjh
         Q8g3jp9ycdNIZ6FwCfeS2fbGfuCmJeeOliwG3fppNGOOTYILxx5b1j+thRhRPDQsvgyD
         vn2balq7FzZ/gfRmnqypVtdQqlwTMfTzrVtKCDjjFNR6ZFeRUDRm/mOHv4Fuseyrgp+3
         ncyg==
X-Forwarded-Encrypted: i=1; AL+hErH7iLer8IAUuS7IfbVBaQGZtm2p1RKHeZLoQIavD2I8+5rX5Na8w7Ddt9+IEydCcGbiJKkcaCaNU+Ln4w==@vger.kernel.org
X-Gm-Message-State: AB4q+uH74W6iz+W9BDCVAsbMi1vH+YRj3xKRv/512X+vwuCR7O/uTIMt
	qUzm20zPkONUxPyjpNZLN0T6OZQSKmDij4wUZ3WKPQDODNuA8c0ReUbwHq2b6JzF
X-Gm-Gg: AZFdTZeAdoj3XBd/cEUGrYmo2LETKwxUTbtT3gcGfoAqipm5gV4Kry0RD+qlxF5IGJh
	yLsH6mpwEig3g2Sx2IsUQTgIt4TKcZn9pDTlW+SPmnmOG+/FrNy5gmZuF94uJTU2mfKRkSmr6G1
	yPmHaUCExJeoqQ+2inAD5uETS4VxLN2E9E2kavOpVu3DydDQ3CC7fhaxGGVnw/vCJGusmYPhQaW
	X6eu6Dn4Dq4tDqckt0zVJNKtvHYRXBWgSTw1NZYtBz64jlgjAhg2DESpYpunWgQXfDZgy1BN5OD
	jVxxgr7Htg8CGhBcK5M4dAmQg1JHZRsUh/LrOXGt1UfyDhlIisDFQsYCkH+yqfgkdrA1tVHzy/D
	u3XOvKkGErOcHuOIHqwb5W/Lx0MfuhnUpClkL4BGvt9OSb10nqhfPVHHcLRAQF4P4dyiL5Iy1V9
	6FT2PhO9UoNs17O16uwWp6Q/WXOlgy31t4q3Fmc+ws45CM2hrJ9i+kAmUmSgtYv0Ngiuf/3Dqb5
	ezZZ86DOwxwW0l1YyeszNM+nLdUOcnEF4i7n/dYRqjzL5y9rpAevSvHi21tRwOWic62yOFwgwxv
	BN75ineZp2fVxD62kjrniXADMkPyLhSehsK+//jlzCYxaxdrZqFsT+CXbq+gs/f1KwH3hnoymSY
	TM+aly6/CWIyT9EOuckJ0wcqsKvaXNontxlaDgrxwlJ3MV+ftW8llWe85LI3inx+6vMKnh0aG/y
	DFJAownE3SfQbTh3BpJlkcgqmjUyc/GCfl2msjgkclR2I6n9oVv15awQKPrLeR3+kfBcaMYYfiq
	A==
X-Received: by 2002:a05:6512:1391:b0:5c3:5fb0:8511 with SMTP id 2adb3069b0e04-5c51897d39emr1701366e87.60.1797258844801;
        Mon, 14 Dec 2026 06:34:04 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af89b67sm1464436e87.21.2026.12.14.06.34.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:34:04 -0800 (PST)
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
Cc: Sumit Semwal <sumits@kernel.org>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: [PATCH 0/2] drm/panel: novatek-nt36672a: Add Tianma TL062FVMC32-01
Date: Mon, 14 Dec 2026 16:33:49 +0200
Message-ID: <20261214143351.94173-1-gabin278@gmail.com>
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

[1] https://lore.kernel.org/all/20261214-nt36672a-prepare-prev-first-v1-1-4d9a19fa9608@minlexx.ru/

Andrey Derkach (2):
  dt-bindings: display: novatek,nt36672a: Add Tianma TL062FVMC32-01
  drm/panel: novatek-nt36672a: Add Tianma panel for Lenovo S5 Pro

 .../display/panel/novatek,nt36672a.yaml       |   1 +
 .../gpu/drm/panel/panel-novatek-nt36672a.c    | 152 ++++++++++++++++++
 2 files changed, 153 insertions(+)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.53.0

