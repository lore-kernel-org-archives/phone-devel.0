Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640100;
	b=Gjxz5pemJnhPteZZCdOc5GJNmcJ3lIa8nI6itFe6qpSxdxogGv+dDXvvwuqhlXHgy0xs
	 9iUIjAg51UJf5duo+duRxNSjR7axa39yZhSd+YOGYQQwkCU9zsXI2At3mdTUHab+l0W0O
	 mxDbe3Mwp+xCM+lPsbgaEkhdUDTg9AQ8ChyZo4YjvKWFZKMNjnomvUxbR2B27INcKyvIx
	 19JSpMPnktuteGts50fgCFCskMXv8+X1BNuaQ3ibS3HgDbaWvU1pLKw7pvemgcile6XLE
	 Ck11Y9IO2MxCGU3FvdIRrUQsc3ow+AIAQ2fJGoF8og48WSJBorrBAmWCvU9dDaXKOiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RJGZmiT1qVU7eNuwqK20+yL0tKHqXI1AePh0MDyuGTk=;
	b=bzX73wUvI+QesTDDax4sDMx1ON+ThrXI1mAo3LAukESn+pyzeE+5J5Wkz/YLn/CsBs8r
	 hO8xgUID2b8Rccht4TqPMMzwe2tEHiVRYVtA8jGniBUMWkfQTvCw6/YDwj8PB+HUgUjt2
	 wnKSsNpN8JCuvhkO44h/rTxVvA9VpLIzi770GvtWPbACr1CJ0BAkXFWH3VMmwL1yPI3z5
	 WeQFTu6uAN4dgYYuzQfETU6ZBX+8Lwqclyph81xAZs6Kzb5aFcTKROCmIS9hjpsxfmWBU
	 mS43JfbZW8HHXFfgTbeGccVKyYO5JYOBTDJ06AyjG5OGyzXL8bLH823qVGYQoDHg+9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JtgLiXTq;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB275606A688
	for <phone-devel@vger.kernel.org>; Wed, 30 Dec 2026 14:14:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB275606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JtgLiXTq
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33fb4680717so14211738eec.1
        for <phone-devel@vger.kernel.org>; Wed, 30 Dec 2026 06:14:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798640099; x=1799244899; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RJGZmiT1qVU7eNuwqK20+yL0tKHqXI1AePh0MDyuGTk=;
        b=JtgLiXTqi7zo+/7MwRVfijTH8fQ2nHWj9O575ScI8IClFmMu5v8TQfG1W403q3y/FN
         U1eMB+5ZLPNqiEk5/9h+S4GVafI2JgEouWC26GxsEztNcX141A90LJfPz2bM2jzuU9oN
         IJIEwWmZSRrMY4d6CDL7W+3aBjgwSGA/z+T33+d7E/EQjPo/4nHjt6ObLLjZTa9PtWk4
         ltG/xZslmkea1em8ZMu+hSXPwArCF2QZwCX8VIMJrWL6kVJ/A3tIU0xivhS7+MhQvaRr
         5gzIA7VPoZSeI4nFuvNHyW3/6jcvMlffazqYWAx1oK0Y5fzPScsRP7w8TmBfQICrT4rq
         TINw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798640099; x=1799244899;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RJGZmiT1qVU7eNuwqK20+yL0tKHqXI1AePh0MDyuGTk=;
        b=z6Pwq2g0yxIZ0t1sWK1QIXbaHnLMDwKEiwISCfUBmKmCs+FGiMJS1GeM5Oi2R/8Jvn
         H0SE7XHOIsm8E02hi9nc0tSyM8pIJer9Mg0k8vE5BqMZCRlAt2ZppzM5vkg3c9GC2qaq
         Hyn4wy3n8JZNJSDQBkzIwI316M0sqPw6B/tok8WiBvlkRiwWDjZ/0psuFXSGjo9pT2y5
         4Lz7YzNW1ZmzxrnETKBa1I3/tQMYLcVbE+x0H5Mp24pZWAo9JjgVWDtozehF29BI9xLR
         Kx8XhOCioYnyfGIvwgk3VXgfXJtp8wGEJSP+6mZRYvSaCko0FK2A1bv+GpFrmJdkNShU
         N+aw==
X-Forwarded-Encrypted: i=1; AL+hErG9PmRJE2I5V0Ar/XNLinSSG/PWIonkm3B+lAXcd4iO3Fc1QPItwR8XzgVebp0oqbiMwEniKeZC6vqzzA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHMdpFojhObXr2Ru+cVxYpeTmrAlD+oKNOv+3fypeoMGeMV3/Pw
	qs4mUCABpO4O7PStLm0Xo610+YMLMmv0zK/PL5+UrnMIV77kmoI74QU8
X-Gm-Gg: AZFdTZdv/fK+KbkOONGCfEgXhvUT+w16rxMAwOHgDB8W+it1SgugW4ISgdNmKiiMwuf
	aRy6qaRxwwmflwKMk1l3tp38/wnrmm2SsCPhAc0GXULHRsvK65TSNZEkumm+cIzTHIW4EMlr1GI
	eWGRi7Duzms+Y5G1EqRvH5XCpOIPC6UQGrLSfti9LkWzUmhgzClxdEa8cyGFP239ZhRYVOMkXnu
	Pw5W9zoLucfk9k7nWPLNGp9LxJm0NpW9HXn/YPUvchK+BVJf2/VNORRKtKJjhai9E7maA5KF8fo
	yOX3v4BHlH5oLvw26M0SKpGDvT5+EL2MUWrOok4D7L4wpGfRm1+ly+uU5udgjReCCeovXWXhx2R
	UsMfdyEJ/N9PANXkxD1TJgk0wUfB+Rgw8thZJjX1bN+3hKMmELAK8U0gT/9PY+yt4r8V4/PaIch
	axN4ogy8SOfG+eolJvq1gHl+FU1AWP8xBGLZmLeCaOoU7p8P0Mc8vJO90Nqw3aKNlajwDMb1N1T
	j3fVNzCSDioWFiLyk+qoWY49Ut6wWHuSyTjuhUyjIKpOgNFtmQGKy7q5qXfUSh9h58pAoQVVg1o
	HFhINH0Tb7E+4+dl/KPLOsNKxumMyj0a+lokDWzFO7ZiQQKU55fFsO2UBzw=
X-Received: by 2002:a05:7300:d70b:b0:38a:6aa7:1523 with SMTP id 5a478bee46e88-38b278d06afmr40136706eec.8.1798640098616;
        Wed, 30 Dec 2026 06:14:58 -0800 (PST)
Received: from predatorphn1671 ([124.123.83.182])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm87911856eec.15.2026.12.30.06.14.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:14:58 -0800 (PST)
From: Mathesh Velayudan <123v.mathesh@gmail.com>
To: mchehab@kernel.org,
	sakari.ailus@linux.intel.com,
	dan.scally@ideasonboard.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: git@apitzsch.eu,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mathesh Velayudan <123v.mathesh@gmail.com>
Subject: [PATCH v3 0/5] media: Add DW9800W VCM and OV13855/OV13358 sensor support
Date: Wed, 30 Dec 2026 19:43:58 +0530
Message-ID: <20261230141404.155589-1-123v.mathesh@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This series adds support for the Dongwoon DW9800W VCM controller and
the OmniVision OV13855 (color Bayer) and OV13358 (monochrome) CMOS
image sensors.

Tested on the 10or G (Qualcomm MSM8953).

Changes in v3:
- Split the dongwoon,dw9800k dongwoon,sac-mode constraint into its own
  patch and move default: 4 into the else branch (Krzysztof Kozlowski,
  Sashiko).
- Pick up Reviewed-by from Krzysztof Kozlowski for ovti,ov13855.yaml.
- ov13855: default register 0x3820 to unflipped (0xa8).
- ov13855: preserve bits [6:2] in ov13855_enable_test_pattern().
- ov13855: use OV13855_EXPOSURE_DEFAULT in __v4l2_ctrl_modify_range().
- ov13855: check pm_runtime_get_if_in_use() == 0 for !CONFIG_PM.
- ov13855: return 0 from ov13855_disable_streams() after
  pm_runtime_put().

Changes in v2:
- Merge OV13358 into ovti,ov13855.yaml and ov13855.c using OF match data.
- Factor common sensor init registers and drop unverified secondary modes.
- Migrate ov13855 to V4L2 CCI, active state, enable/disable_streams,
  4-arg set_fmt, DEFINE_RUNTIME_DEV_PM_OPS, and endpoint validation.
- Fix ovti,ov13855.yaml binding check issues (drop clock-frequency,
  use powerdown-gpios, fix example bus node and 1-based data-lanes).
- Update DW9800W description/comment and mask dongwoon,sac-mode to 2 bits.

Link: https://lore.kernel.org/all/20261229142530.553993-1-123v.mathesh@gmail.com/ [v2]
Link: https://lore.kernel.org/all/20261229091725.345469-1-123v.mathesh@gmail.com/ [v1]

Mathesh Velayudan (5):
  dt-bindings: media: dongwoon,dw9719: Constrain sac-mode for DW9800K
  dt-bindings: media: dongwoon,dw9719: Add DW9800W
  media: i2c: dw9719: Add support for DW9800W
  dt-bindings: media: Add OmniVision OV13855 and OV13358 sensors
  media: i2c: ov13855: Add OmniVision OV13855 and OV13358 sensor driver

 .../bindings/media/i2c/dongwoon,dw9719.yaml   |   33 +-
 .../bindings/media/i2c/ovti,ov13855.yaml      |  127 ++
 drivers/media/i2c/Kconfig                     |   11 +
 drivers/media/i2c/Makefile                    |    1 +
 drivers/media/i2c/dw9719.c                    |   17 +
 drivers/media/i2c/ov13855.c                   | 1049 +++++++++++++++++
 6 files changed, 1233 insertions(+), 5 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/media/i2c/ovti,ov13855.yaml
 create mode 100644 drivers/media/i2c/ov13855.c

-- 
2.56.1

