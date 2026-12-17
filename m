Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797471111;
	b=woR3l/FuvLBlSIPkj0QC7D2hCdBZMWiRssYValBZ65mgLR8CiSfOBknj44QhO9aTv54b
	 HbHocHnTGtVovW5RT6k+qeYsZNDW1U0gmuwyTJvFnoClhu3SLswaEoWGXIgtX2pFp3APX
	 nZetnS/afPK6JH5kxnU4mTvvxBcXwoEaQicfksIlyDEsBFyJ/pSa5AwVVCnjIHssTVqhU
	 nKBMx8ezl5s79hSmiO8ZIVFw+QFUbJmx0m0VKJL8sGTa2m6FE5nY4NnqKNJKkRiCzCVcP
	 mQYCVUyb7PWI/bwJ44Df27+eJN/Yn7zdV5oaD5//kSg4Z47OMs2Nzq9YfK/XD2qI2PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797471111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=0yQMOU4GAVUB7M1MvjnuNyDLJRYRRhAWgHiYSr6OITg=;
	b=IYE2TXr5S+oxxhRG1MB4wlmzjH5/SZBoEnlPFGxQZb9na/rRpTapv0YX/Mku+Jyr02+k
	 KGPxI6kQp3K/AOUCy6MviU6p8CoiaMAh/VlGmW/QkigpE4ZNINDc+T3yy/dRX8e2axYhG
	 ORYvHxqy6j+LjJBjGqJ77g3G+f5JvC1tpNl9pCQob4cEI8HJqtQCfJMYLMWYjWSh45NYk
	 aIKDQvG9oS/xtXl3LJDazW5EGqvnT4a8B7j5z2+Y+sLPrISXgx+96usjKO3YZvOfhPZdB
	 pusw1aXvgG4fEEis4lJPGP2DhbOQErc/vIJMuOgE4ajSbS5wPQULayghxBNzvNMo7ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C7+W7vkV;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D822606A31D
	for <phone-devel@vger.kernel.org>; Thu, 17 Dec 2026 01:31:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D822606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C7+W7vkV
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so1603485e9.3
        for <phone-devel@vger.kernel.org>; Wed, 16 Dec 2026 17:31:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797471109; x=1798075909; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0yQMOU4GAVUB7M1MvjnuNyDLJRYRRhAWgHiYSr6OITg=;
        b=C7+W7vkVas52KGD+y6StIawbal4O3xW43g7wZyBqFFL+2hV+Dac1s5zsVa28wcv0FS
         HRSJBA72R4FK4bHhwN/jsOd19G8BuPxaDBlll3oEGd9c0j3ey7rW4FEyFxz3IEhSfFpv
         6iuuoSo0gd6/JnXWEBNW4l75bkIzHv8HMJXG7Hq4kyjvsswN3D0U0UXe0Y0hlN2nQMhe
         E0xmqXQRygzrf19Tk9NE//SCLMeu8E/+4wNTeMZOmKP4IVfbNpuYcVJodg1OpVbEijQh
         BXWsq3eUphjpPhqYOIZ9UyRaDPlN0DI6O7mVXA0Af7YtdnmJKKrPM2kkBkpdG03XT7u+
         YE5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797471109; x=1798075909;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0yQMOU4GAVUB7M1MvjnuNyDLJRYRRhAWgHiYSr6OITg=;
        b=gRXeuh+Nj2orTW0fQMZGjMuh19iH/4wEeYGMEBxVAImM7QPfYVjKN8a89m3GERpZJZ
         fX6QKXEb614uChkx0FLiY5gP6Ru5c24rFno219crPA6pWWd3icjrqrwOSe0ARoCxDWxu
         16bHL9N/F8NQkKrMLwDug4oL1ne8cslPnfOOyr32rsgSLEbr98zeoiMv756nbTTjfulS
         AI+8mIHxV6sVWjKLUR9G/xixUelv6wtvE0fdxOhNC8sQvVaXFXSGgbkiewmHqqqmVKXO
         uLsrL7+He3n2UGyra2vDC7GHNG2tIOJ4PudePpjLtiC2v8ZchWfvMpdpUsO+qKDMmqr2
         IlXA==
X-Forwarded-Encrypted: i=1; AL+hErHFmMMcgzHDO5lysGN0YNa3DClFkLTh2bShAO0MXVhXfOEv0FVzlmJL+6BSwPVykc2ah7ndujVsZ/6DHg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFbDlhHR7D1pffL0cmlAp9utPzsl1fMR0jph+jmf8dk++VO7gpS
	Kf0wZ5Ifuw3RTncsXoCyJ24CYrqT9rmVHsdZ50yh2lK0gyklWeK8RqAgj2meMYVXwsE=
X-Gm-Gg: AZFdTZcOD+9y9WOaY3Sx5P1WpLby2nW0PJs3safRg2n3tG/kFSErtipIBX8UTsieFnP
	Rqq4o9EEO2+vFxNTwY7HeEC1/TubnCdkPTdnBo/rYH6IH7C9cbGwUpH7s/Mg0YuxEKSGBdMihOP
	rw5EE7rV2AwwW/9G4B95HjqQgiRvXmKxrcLKLTEU1G6v7MshGc6LbSPGcFOEQ35sVpNvcJmH+A7
	3sp8WSPWSSzG4aV+oVaX5Ot9L/eSGy2zH4xFVO3evNBndNfIskuFx/VC7Dc0VSmQFjEx7E9544j
	wDPrug78Lfm93v1qHbezxczYdIO4qrEj+V/QRG7yXrR7Hlrgo2Ye75WO4sKWWv7TSDBDYm/VOBo
	WkG0Hvs1JLuGo8QtKgjDMrHRpk0aCnaOO+uVPJYBG3/jUfsW5g7OUrsshimo5qaDR+bEjQk/9/n
	vI9bqTLaDew9dDo4XrEfXw0k4Y6Ar9S2KaeW4/wioZObDEwyayZJR29Py7jJYbMyAe5PUY5hnMt
	jDFjbZJtWfYXT5x8MzemyuXVbKBSwJBA8kM8Uy6QbA0N3L0qAInrCIEaX2A2ZFsa2FsISJHKpNH
	Ko2d4mrvQpn0GgoAmr2mgBVLKbIXGLqBfNp2EAr2BUgs3zPHC/pgOdWYPx6liDVexwX4l17mkyo
	vNyQN43Cw0U6LhkIUX82lyLxxZwRtUAE8x7cQcvfEy6bvob7oSQ==
X-Received: by 2002:a05:600c:6308:b0:4bc:36a1:e30e with SMTP id 5b1f17b1804b1-4bd9e0df38dmr4416655e9.31.1797471108750;
        Wed, 16 Dec 2026 17:31:48 -0800 (PST)
Received: from [192.168.0.10] (catv-78-139-0-46.catv.fixed.one.hu. [78.139.0.46])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm142621685e9.9.2026.12.16.17.31.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:31:48 -0800 (PST)
From: David Virag <virag.david003@gmail.com>
Subject: [PATCH v4 0/2] Add USB PHY support to Exynos7885
Date: Thu, 17 Dec 2026 02:30:31 +0100
Message-Id: <20261217-linux-phy-next-7885_usb_phy-v4-0-ffd69bd78024@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQqDMBBA4avIrDsQ05+EXqWIGJ3UKSWVjCkp4
 t0bdfm9xVtAKDIJ3KsFIn1Z+BMKLqcK+rELT0IeikErfat1bfDNIWWcxh8GyjMaa69tEtdu5ez
 8YDujPCmCcpgiec77/dEcluRe1M/bEtb1D++HH6h/AAAA
X-Change-ID: 20261217-linux-phy-next-7885_usb_phy-3bfd8a70fe0e
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, 
 Umer Uddin <umer.uddin@mentallysanemainliners.org>, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, phone-devel@vger.kernel.org, 
 David Virag <virag.david003@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Paul Menzel <pmenzel@molgen.mpg.de>, Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.15.2

This set of patches adds support for the USB PHY on the Exynos7885 SoC.

It was split from a set consisting of DWC3, PHY, and DT patches to
support USB on the Exynos7885 SoC [1].

The Exynos7885 has a DWC3 compatible USB controller and an Exynos USB
PHY that theoretically supports USB3 SuperSpeed, but is not implemented
in any known device. The vendor kernel also stubs out USB3 functions, so
we do not support it.

Changelog is filtered to the changes relevant to the split out changes.

Changes in v2:
- Use unsigned long for set_ref_clk_rate
- (from Umer Uddin:) Error-check clk_set_rate, and fail if returns an
  error.

Changes in v3:
- Add Tested-by and Acked-by tags to phy driver support patch.

Changes in v4:
- Split out PHY changes to separate patchset
- Rebase on, and fix compatibility with current linux-phy next tree,
  and fix typo in commit message as suggested by Paul Menzel
- Add Tested-by tag

[1] https://lore.kernel.org/linux-samsung-soc/20261125145458.2594179-1-virag.david003@gmail.com/T/

---
David Virag (2):
      dt-bindings: phy: samsung,usb3-drd-phy: Add Exynos7885 support
      phy: exynos5-usbdrd: support Exynos7885 USB PHY

 .../bindings/phy/samsung,usb3-drd-phy.yaml         |  2 ++
 drivers/phy/samsung/phy-exynos5-usbdrd.c           | 27 ++++++++++++++++++++++
 include/linux/soc/samsung/exynos-regs-pmu.h        |  3 +++
 3 files changed, 32 insertions(+)
---
base-commit: 495f98f8dc61da7c5d9ad11ac7d07ee2cd2154cc
change-id: 20261217-linux-phy-next-7885_usb_phy-3bfd8a70fe0e

Best regards,
--  
David Virag <virag.david003@gmail.com>

