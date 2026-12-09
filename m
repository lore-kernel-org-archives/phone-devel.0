Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815747;
	b=cFsTuO0QErDm6scaNQMWZWH9kS45SPp3TvpttKVN22rGhlnk1oO25ai/IgHkMuanSC5Z
	 LS4tnnr6r0kHiucJwvkzEWOf4QZeJocHG7IHiBE0vk6sEwLfHCyylCYUkr7DD32g0WLen
	 yTy2pSvIf+b+QyXPVyRIS04cBvhGF3834uIa4z/cjgcXPnVcEJ8A5fvEkg5PflqTNs61z
	 /lhMhWT9srdPWEcHNpR1c1QmKk3trwDG7zhy51i3qTSpaMIwqN+3ylWQrKrQCn60gTasP
	 8+Y319LVgt8Gn0mvkV07xRhl0D+CDakvpsKDKw0Zm8uoJKE1q1OeBZWd3LQ0KWqhPaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=HcWI5osp9c1Fo1du/KuGgCIg+GkYpiBkXApbCv+z8H4=;
	b=uZPBOTlF4369ODEzpbpdc08x8syDhsvBclYsctn3llcCsp+0uS8G389dCtDBVn8hVKgu
	 hzqntQ7eQczRBWxY30V6FwRCzeWykzpVxoWpT4fGDgqrsg4DC9Rg+HpGlVr75Ax1ohWau
	 G7QEkExvujWpUS6voXz4zysH8SyuY4l2cOqavTlZEq4LGsjwolKwDYaAAhImAq3B8GxTs
	 CuF3/7KLVoU5sPviTItCCvzixmU+Jphpin+/CywQl5M7RbQP+yN+Fov0u1TZ02RifAze9
	 3WAFyUifZgMq6HYsfR5ma35WmdNssv/2YWGf0toW48PkH1sDyTLFYbAxahONbe2Mqig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RbRwXnih;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F069606A339
	for <phone-devel@vger.kernel.org>; Wed,  9 Dec 2026 11:29:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F069606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RbRwXnih
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5273da69b9so107691466b.0
        for <phone-devel@vger.kernel.org>; Wed, 09 Dec 2026 03:29:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796815746; x=1797420546; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HcWI5osp9c1Fo1du/KuGgCIg+GkYpiBkXApbCv+z8H4=;
        b=RbRwXnihI4di3/tzc4vPSjko/YvbtWX+lIh0ozaL2zBgRN9EzTLOy8PpwmQOz1mMnc
         adfeBlEianepveHNOOI010p8f/WRpwrPrHEpLrVNY0bh91a1z0b4Q/B/hgcxFXVyy6E0
         SP3ttEX5+i/K/Zqx2MjFs5jqhbDZ/MRNO7/LCJh9Bzqk5S9SMKGImyh9gU6Jr7W8H5Q9
         5MQhQuXSiu8+VE9MhAIvpsGlFfgupffgbjYiYdFZzk6F5ARRnE8Wbqe6bQbs+lDvl01W
         xVs2oe+0ycxTXSxDuQ0gm3lOfL5CJtJQXfAM6h7DX7LfKvTBmDZ1JLCDnnzeFbbNXZrv
         QihQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815746; x=1797420546;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HcWI5osp9c1Fo1du/KuGgCIg+GkYpiBkXApbCv+z8H4=;
        b=s1Hh+bDEisHaVXNIPhuVm0gNqX77kPbBsMR7XcQKnxClFQY2lrPjqaKKGXq1RzwjNF
         mJOGgpkIU219LIXPpNgCf6t9AYouq/X9kWqYGYkW19IXUMXx5jxllsLD1RvFk2k/o4Qa
         Ew8SxblDNyKj1q2u2m79BUjiQW1H/yodgOy/Xeqf0enpJjUFeoM+2/P7n22wcjzgLnyv
         3sTaV48KM7IC4AFbi/2QN6YgEszQwBqRuecB7ZvtLhbTDbkS8zJfx6Q/ZZaGFLniHDBa
         wCimvaao5jNQVt3X8kXd7/OeWXPMU6EpyKreTyLR9OCpJGziXPNKI61/SiofkgGDHtCZ
         2kYg==
X-Forwarded-Encrypted: i=1; AL+hErG1G+FTWlx+/Azdd47LkpNIXTLaY1ZPjF/81VisH6ag6l6xxQGkB5HFl3JRK8jWULJSSQ92xZkIYAMrkw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGJhMlUQjHAdu1uAMXECHsJVa/6gbUHIHDvg7zr5zDeJRfr+x7f
	cmxeN55LRZa8SK1sRS8hO/Zv9JkVyoxXwgVUTdZ8916g4iSeEJBNtzcvjLjbilfPuy0=
X-Gm-Gg: AZFdTZd+HE8KXGUcba3KjmPZakr61vN4RHxRdfm1CikEp7BL9qt56NMwrVuAH40UoWj
	o3tBGLQh/qIgKGY/oHtuklskuIShkMxqAiqKlaDfcFb134Bhh6Ij0Bs5lNuZUGnWBuUmXJbmaZw
	FfzEwZah6JV5hMNgEEUjms6wByOLE5wYqd8eyIung8oKjB0uZLj5tZHWGPAE42cWPvl17u47lZz
	9uve1dKXMX6f/HmTLp//7Bef5Z4YZSd65BFCdgKFD2RCzaZaVYjg8MNxk49xTl/EFS0cjYvUTmL
	IQ4V3QduCqABRyv+YTRUa9swGpdxCPzwuxFzK6ITIdEhXzNVEpd3Hwq8O8Hr86yMyEmo/ilcOmB
	xgfWFLGdiLVrxnPR5HSaGF+O1We8Jj4gQZyzIYuMEfNOssouz3GeIXLn3YID1+m4Lb6z31zIvRx
	1hbXmzNJO4ME/IY4DCvI17pAx/pKAlUsqW9hgTQd3dpf4M+8Y3b/TJVEQ9CNajQ0ogQ41I0wMj/
	OOYyIGx7tBG+SJZVOIerQKuCjqwZqMRIbtLLBRC96rzygtMWFoIZPxcPXC41pBObU1ddTjfSEKe
	yHBp/kq+xi5SaG+/Zqnwd50E/WrKY/YjB9OYDk1fq1YWTLoq7kocAubd/xoNtXJTStH0M5IbNyT
	DtRAd3pFfVNThByaQRAo=
X-Received: by 2002:a17:907:2d93:b0:c3e:f39b:2286 with SMTP id a640c23a62f3a-c5595e00377mr189095666b.0.1796815745952;
        Wed, 09 Dec 2026 03:29:05 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7c13sm70635066b.20.2026.12.09.03.29.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:29:05 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 09 Dec 2026 11:29:04 +0000
Subject: [PATCH v3 2/2] phy: exynos5-usbdrd: apply gs101 postlock tuning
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
Message-Id: <20261209-gs101-usb-phy-orientation-v3-2-8ab2712ba449@linaro.org>
References: <20261209-gs101-usb-phy-orientation-v3-0-8ab2712ba449@linaro.org>
In-Reply-To: <20261209-gs101-usb-phy-orientation-v3-0-8ab2712ba449@linaro.org>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Tudor Ambarus <tudor.ambarus@linaro.org>, 
 RD Babiera <rdbabiera@google.com>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, phone-devel@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.14.3

Phy tunings to be applied after lock are never applied on gs101.

On gs101, gs101_tunes_pipe3_postlock[] disables the high-speed squelch
detector when in P3 / U3 to save some power. In U3 (USB3 suspend) there
is no SuperSpeed data traffic to detect, and link wakeup uses LFPS
through a separate low-frequency detector. Disabling the high-speed RX
squelch detector in U3 avoids keeping it powered while the link is
suspended.

Apply PTS_PIPE3_POSTLOCK once the PLL and the CDR have locked.

Fixes: 32267c29bc7d ("phy: exynos5-usbdrd: support Exynos USBDRD 3.1 combo phy (HS & SS)")
Cc: stable@vger.kernel.org
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/phy/samsung/phy-exynos5-usbdrd.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/phy/samsung/phy-exynos5-usbdrd.c b/drivers/phy/samsung/phy-exynos5-usbdrd.c
index ccaf0f27c4c8..f647688c3bfb 100644
--- a/drivers/phy/samsung/phy-exynos5-usbdrd.c
+++ b/drivers/phy/samsung/phy-exynos5-usbdrd.c
@@ -1745,6 +1745,8 @@ static int exynos5_usbdrd_gs101_pipe3_init(struct exynos5_usbdrd_phy *phy_drd)
 	if (ret)
 		return ret;
 
+	exynos5_usbdrd_apply_phy_tunes(phy_drd, PTS_PIPE3_POSTLOCK);
+
 	/*
 	 * Set this while still holding phy_mutex, so that the orientation
 	 * switch callback can't miss an orientation change.

-- 
2.56.1.987.g2ec0ab4260-goog

