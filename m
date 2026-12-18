Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589175;
	b=liCxhKvFZbVEaA59FY1qjKYlhXXh4ay880E/ZF0X3TuXG32U9gu5I8nDNHi+s9bu4JoI
	 zh/JMkL8w0eilKRMj58KqK8x0la3IbKHaTciPpQhgNDAijsaJ35m+LUW3ePVQ4Qp2ibRQ
	 3A7LXT5tZ7/PYl014Jbje9yvoDT9UTckrzbhpeHrVp8Dc9jbKtvVayYrplKWhceD5auAW
	 X/FRvCHaNzIdCwV4wNsSW3CVhyMmmNvdkRNjgyATubZXpWFQtQtQAfbDLqrbO5KKHLbC5
	 uFv4v/TYZxohjgWN1Dzx8Bm3iY7UUsfmGyZBdPrNho4nYdeWRsSP7Lf/CS/y07NzNYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=bp5ON1yrM1d8DmIcGdxGpgbKd8bqbEY9ZhblzxVrrS8=;
	b=1xkLdpenIFBgJiyhyfdYBDxcmvd9/whcHff1JDn3oPy1OrO1y7uRDW7v3O+lsu9NJ9uW
	 PVdLxGvLtpGGvmVk/xwlUIsIykTogBrV4UglUudzJiO4S6YWL7203YvOoMSjMvJb/Dmaa
	 7sIylui08XJcs80WsRlgGZCzHwaQhvvlgLIjb8CS3lAMqSvctrUVNhdL5kginkyWCQR0d
	 kcf4wBz/B6oFyPv/6yP1joer6GBRCTzGd6gMuU9QZ3FE2FnJo5xXwhhEnxILxqRsMZ47W
	 at8gijRCAyOklFbAejs876TqUNxT6b5Gpe+FX6da1j4deePJwTw+BSHt9ODruZvz2hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=S1lrij7c;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4889606A32E
	for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 10:19:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4889606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=S1lrij7c
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c560b2eaa55so253963366b.2
        for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 02:19:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797589173; x=1798193973; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bp5ON1yrM1d8DmIcGdxGpgbKd8bqbEY9ZhblzxVrrS8=;
        b=S1lrij7cc4rbCRPXTIXpa8+0Z4CEu7E93wpYctyCQTf0pLaVUwrqlbNQj+YfC/xZig
         ewdieuRW7xFqJxt5rZZnM3fKaTjRTeB8jGiQJO8nlhtGG++SZ2KuYdXiynykZfm0W55J
         YLw2ZbMA8zUq+1IRCVq7DnI6+7lTvvI6GCEm8hdvK62Zc4uQhzDO3q4KcO2hnFHJDFox
         7FxWkuZAmpfLlhV2qJmODiYKuztF3T/nugM/854mEtmP7GWVbzdbOZtV5gACbVEO4nHe
         CNDpmz+kf+DfkrkASXMM+Ghy2YNClrxt/O8bvmzqbhIYap5ZERajCOtIeLudFS5TfCWM
         zJgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589173; x=1798193973;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bp5ON1yrM1d8DmIcGdxGpgbKd8bqbEY9ZhblzxVrrS8=;
        b=rfOqUNaJZysWfE+BKkdz0PSbjkBWyP/0PQXWSZ6CZb2P7wOerYoTlubmm/SOKStqQu
         vQlgLKm+7x/boMSHY4s/jRb50zbz4KiJOCyh/IWLvjoCp0+G2cW6JvRhRcAQymrxSGNL
         J357yb8RJlvqsSIyvog5VRR5Ta0Doxh5CXJrkDGqA0MSEtXUlwY8MrO/Bm7EWX3wH/iT
         OURvDbn1PC9w0fkjfM8GKGkCowzJamDDGWk0mdKAb4+26i9M3+fVTVkeFQ4kZtgdJYPA
         vk+t3v3+R1/Q6hmmIpIKwulJ6CpEg66dkQ3aK2CWzyvWTUzCDxq2Yvote6dXYEmzuxZw
         Rvhg==
X-Forwarded-Encrypted: i=1; AL+hErG9yDN+KM08N5C5habTE3vEHBr/A9201OrHKx5YK9DPLSGFlMzUnYnqnHT8mtz3/vvaOSeayeuF4wEZkQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uE4+23zSkYtKH3FRl5vGXoiQxe5dEHT4DJnKLtpYTG9NWyfBbdC
	kiI7U3Ap1jT0cljRb8UbitvkcMRhR41qyR1jbJ6xH15rqaCWXBly7gdkLdRxvKnJHtk=
X-Gm-Gg: AZFdTZfbaT3ifIR54GzSABJCwzcenTjC7f3YoJ8ClvOLmM3OjilryRTita73g8n9zEh
	eTENDySPUpkRSkh9jPSKOFFiHt0xCGjOUvxT2OPjpGJeu1j4qzw/WwM4bTa5w1G19wIo6wj47rI
	KKoT2DSoris/7fXl6lbSLSUcaQKE3OaqJmdYbP24hKKQxEGEyFKM5fvp56mHaFALGy0S8/iCNpF
	CP6HuqUuOZOr0OMrXNQF0eMwMsjtg0wiMCZJaKU0REc94alh14gnzh19CigvOGSR0L0bOXxq1Ge
	ctrVrUSzPSXtGqH9Gi+JFuxcMUarcyuDkRC/tB6XxpuaWwF7+mqbqLYibItcCSN7q+w4YYwRIXw
	gBB6rFHf9S31u5m6CRD2q2jBFh8NJOZEup4qtAt0X2WvlAFRMU7vcoU8NMF8kmGpS86d7aeXBr6
	qV/t6vivTq+HVdmkTxZ9P6JEAvnSpzUo5w47vL+3XKcotmPoNnB8DmBkrzXw7MRqBdTehHkM2p1
	Zfm5ZSQX4utFEZEcj4CHcl0Dgwp5KLusVz1flvOQ85tVfWcTlRYx0/reYnVy7ZfN0uBse/E75nb
	sYgTiSSVQQgUr9PpsKpkmqbx3TSvchULmiu0l3754iITn/Ic4isNUse86CUV6HFJkGZ7rioAKb4
	EtCy4YTbUB3mZkM07z7k18IIRBPHxFeO1K65B5ESw
X-Received: by 2002:a17:907:fd8a:b0:c50:475d:980e with SMTP id a640c23a62f3a-c56a36f77f7mr336453766b.38.1797589172973;
        Fri, 18 Dec 2026 02:19:32 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c578e59b47fsm26258666b.32.2026.12.18.02.19.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:19:32 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH v4 0/2] phy: exynos5-usbdrd: gs101 PIPE3 init fixes
Date: Fri, 18 Dec 2026 10:19:30 +0000
Message-Id: <20261218-gs101-usb-phy-orientation-v4-0-21a630cee35f@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIALIIJWsC/43OTQrCMBAF4KuUrB3JTGJ/XHkPcZHEpA1IU5JaL
 KV3N7pREcTNwBt438zCko3eJrYvFhbt5JMPfQ5yUzDTqb614M85M+JUImIDbUKOcE0ahm6GkMv
 9qMbcAimNqR1Kx4mz3B+idf72tI+nnDufxhDn56kJH9t/1AkBQTthpM6Tanu4+F7FsA2xZQ92o
 jeKxC+KgIMQJTq1c9VOii9KvCjiP78SmaqVpgpJKymbD2pd1zs7Zf39WQEAAA==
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
X-Mailer: b4 0.15.2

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
Changes in v4:
- Patch 1: Retry PIPE3 re-init on replug in the same orientation after
  a failed re-init (Sashiko)
- drop Reviewed-by tags on patch 1 due to this
- Patch 2 is unchanged from v3
- Link to v3: https://lore.kernel.org/r/20261209-gs101-usb-phy-orientation-v3-0-8ab2712ba449@linaro.org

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

 drivers/phy/samsung/phy-exynos5-usbdrd.c | 70 ++++++++++++++++++++++++++++++--
 1 file changed, 67 insertions(+), 3 deletions(-)
---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261119-gs101-usb-phy-orientation-44cc8f14f020

Best regards,
--  
André Draszik <andre.draszik@linaro.org>

