Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815746;
	b=wTu4Wmo+yqa+H1JFrTvfODXS8wopp11tnxMWF/znAX53zLFBAZKpo3aNwCVuFshojMzc
	 dPrumLJ0gwJu3Jv5yBEB74zaBDB2Ev/jZbk8yosSgc5cwF50cd5QIBaoOXF9brHVp+q/E
	 n3sIzxcT3EisRCucO5V60p+BRw2yPf6ex8qWLmWXHPkHY+1P6qoTWvyA6OAs3LyhV0+71
	 Ye2+RsAZZhMrAJgLv6WW5v2nmk/5nKNwU7QQ301hQEwIgKVDF26vInLFFiA10vJz8+12h
	 fdm9tg9EoYO/rb9g4ZN4UQUr7S/5TQa67CWJItshXNnS9Fn3Y/XXTcYcMFf/Yi4lzjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=WG/aMCcWqT+T1EHEeQRCGz6X3diMTJLEqrAqX+4l0/E=;
	b=pfXgdXKzOlbxXKbZyAoZgYM2BL3oRLFKquYeXaCB54in0TS+2vqkpATBwCZYlGk9coRF
	 PvN511bgU0bi5XqiFdz7y9BxFLFDMBk5IZQMtUC0RtmTnviLx11yAd2Tw3D5DCQH3nR4y
	 7/vI6hBBe14MSpfK/oSUJn+/PPqSacTJ35csVQDc4gqxxIKFWQ+Tp28xWwjn+VgMYAS5c
	 BsTf8fBTXoKMcvfcU2v3T06iQPHR8swKfEtyC/X8Po+i6MZm3kTCgC1IZF4HiXFH4QCa3
	 rDZin0r/bK0CHT+jbxLvY9VrUJncws2Ghy1Ctod3cnv4KSA01SoNTYOEANaz0HrGXpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=w6abY2YM;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70763606A33C
	for <phone-devel@vger.kernel.org>; Wed,  9 Dec 2026 11:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70763606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=w6abY2YM
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c553fbacdfbso75942366b.3
        for <phone-devel@vger.kernel.org>; Wed, 09 Dec 2026 03:29:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796815745; x=1797420545; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WG/aMCcWqT+T1EHEeQRCGz6X3diMTJLEqrAqX+4l0/E=;
        b=w6abY2YM7pk4JONv6f7wHjGamEr8E4s2kkwuu3R1NLt17Jz4SQZWTDAwOX5nBBTX6K
         eN6g/esA0bFiSXp6Iq/+uyVshu0i80zcr04tGtwrjo2jTFrm/afF94GM6iu2EqNE2Hf8
         GrAkAT/jyJutzwQsjADd9RtSeW6LqACdUB3TnRE3hbz2kwYLCLmVGCl9wjO7harod1Lj
         mJJnwqMUYzwVOKtpFQpMuOTyvQ7LC48AGJ/+8S9k3pjQ6mzQEvXhUS7Q01KQ15mLoeK/
         3ctohVTayOvy5uqkjnziKM+i6m0jFQ0pdcAaQ03RYe8bXhRj0Ji6VYC905S4/l5I+8OT
         wnDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815745; x=1797420545;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WG/aMCcWqT+T1EHEeQRCGz6X3diMTJLEqrAqX+4l0/E=;
        b=1VPmU7YrbH9cGTfSyzKGQJs3Rxw0KxfEGIjR7ipD75/iLOSjCKqmTUWsyjFFZlmJ0a
         wIQR14+f/8pkxuvnrvJKvkOVhYbMu19EEGrDDcsfEhzg+X6Wp7RRUti0snqFTipXHurG
         YPUe1NSeH+ZsduRYyngQvuMKb+wzoWOJb0avy4o9ewXZkCJ/NjA+936S39zxLhRnonFI
         ejR7A9R+lKwOcK+Wtc5KE8/zna+2AWtVQT1qLFQOv+5PtBESBkyfd8LgcyIA6gShrjER
         +wxoKaMk8ezpzkhqzNvgnOkNaZoOVau0xMd5+04Mc5VNk5O3DxL0N4RrRDteoygttMwX
         wtnQ==
X-Forwarded-Encrypted: i=1; AL+hErF15mlPqRXkSslYr9ijFhadEd9V9M4LUkCR1k1t7zUjjkOy+uTT39i/+6FEnailLIY8DNYMBN9zQj8Etg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGcIqQNB0mN6tCZH5gQbGyOQv8VQGsxRHM5xNIHw6vvNrSyKAZW
	hdrZPCU1L772G1ajSXVSsUKBbedApeDoWT2TQ0X1Wx+1ZtDa7RG/cTyEu0iHkSbjaEY=
X-Gm-Gg: AZFdTZdLanSPpgsvFyfkyJYwyYvTVXSrCVZLHsVmutln3fzR8ZQPfUvW8ju2L5bt+sR
	qTDEy2eXlThjROdBk3mNx9XEaP7TBtlRkqWoijScpqFBjrKAjt5I+HMtQv0tnPiDUOGLbm6GbO7
	bf8gSG1vPTn6mybc4X/3N4P9WwR415MfG+h72k6MAxMrpSRkmp5l9DcS2P2YlQAT+1h6IyKaW+R
	cUxV4LT4xU1ebLgc9hBamWmaENuuqIKXpckhnDRh5AOYNtJFeO8SiYbIDEw6W+i3G70qwbgJMVl
	33KenrHoLrJZ0MirI4E6Ye2At8sqOg6KmzMAu1VWzuGXmJqaC50JRZbpZhzFsmZ/PYek0j9fEuc
	eqCYR4kyAkleF2kmbQdSyNVLZc+Zdsd+SzgmZEzEPWo1z4vCGyPGRXmaUd3nvyBtJnPhXrZzSk5
	o9QgJU+IOdTZ04CEAp1FhL3hHln1c3JZN3O80vEaC9KQTtPhcFaRK7/p4dw7CaxQEcXk/U/DYKB
	quORaHaCR2h7Hwzs2W85Wc2ghthyo87RB8bv91Wl0Bh1QviPOJjl8wurpUBC+dCtmwfkPH+aLYp
	EwxAzWPzZ6iQdVnIP4QjvlNUt/vvc/LmeDqHU4uMHGAptE4JPWZ+HIJJ4180NRt4detEfePF7/F
	5Qltz9I2TI67Wlm8z+A==
X-Received: by 2002:a17:907:9304:b0:c50:c04d:cbb3 with SMTP id a640c23a62f3a-c55956a928cmr205278166b.0.1796815744839;
        Wed, 09 Dec 2026 03:29:04 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7c13sm70635066b.20.2026.12.09.03.29.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:29:04 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH v3 0/2] phy: exynos5-usbdrd: gs101 PIPE3 init fixes
Date: Wed, 09 Dec 2026 11:29:02 +0000
Message-Id: <20261209-gs101-usb-phy-orientation-v3-0-8ab2712ba449@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIAH47GWsC/42NQQrCMBBFr1KydiSTxFpdeQ9xkcakDUhSkhosp
 Xd32pVuxM3A+/DezCzb5G1m52pmyRaffQwEclcx0+vQWfB3Yia4qBHxBF1GjvDMLQz9BJHkMOq
 RLFDKmMahclxwRv6QrPOvrX29Efc+jzFN26uC6/pPtSAgtE4a1dIVjb08fNAp7mPq2Jot4iMl5
 K+UAA5S1uj0wR0PSn6llmV5AzHW3NcOAQAA
X-Change-ID: 20261119-gs101-usb-phy-orientation-44cc8f14f020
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

Hi,

This series contains two fixes for the USB 3.1 PIPE3 PHY initialization
on Google Tensor gs101:

1. Re-initialize the PIPE3 PHY from the Type-C orientation switch
   callback when the orientation changes while the PHY is already
   initialized. When a cable is connected during boot, the PHY can be
   initialized before the TCPC reports the orientation, and DWC3 runtime
   PM is forbidden by default. Without re-initializing, the SuperSpeed
   lanes stay programmed for the wrong orientation and the link comes up
   in high-speed only.

2. Apply the existing gs101_tunes_pipe3_postlock[] table once the PLL
   and CDR have locked. It disables the high-speed RX squelch detector
   in P3 / U3 to save power while the link is suspended. The table was
   added in commit 32267c29bc7d ("phy: exynos5-usbdrd: support Exynos
   USBDRD 3.1 combo phy (HS & SS)") but never applied.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Changes in v3:
- rebase onto next-20261208
- collect tags
- Link to v2: https://lore.kernel.org/r/20261123-gs101-usb-phy-orientation-v2-0-3361fa5f7543@linaro.org

Changes in v2:
- Add patch 2 to apply the existing gs101 postlock tuning table
  (PTS_PIPE3_POSTLOCK).
- Patch 1 is unchanged from v1.
- Link to v1: https://lore.kernel.org/r/20261119-gs101-usb-phy-orientation-v1-1-bf3c4bbf328e@linaro.org

---
André Draszik (2):
      phy: exynos5-usbdrd: gs101: re-init PIPE3 on orientation change
      phy: exynos5-usbdrd: apply gs101 postlock tuning

 drivers/phy/samsung/phy-exynos5-usbdrd.c | 63 ++++++++++++++++++++++++++++++--
 1 file changed, 60 insertions(+), 3 deletions(-)
---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261119-gs101-usb-phy-orientation-44cc8f14f020

Best regards,
-- 
André Draszik <andre.draszik@linaro.org>

