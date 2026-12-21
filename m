Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845737;
	b=rsMsHBaYm5zp02E1PvFRjmw1gtyIoiOq2hxHyHdtLBM4NwBlRODBd0f/93hzBrN3YQBd
	 R7syYXJ95TabeQ2j/GETwkQbjsPoP49IVPodAiGByZvgkoaviy5XY56WZrrR/WCTTufw1
	 +0ge3lo0BSTU0Heje0xaTwkXEzJa6bMCYco1anaNpscUZOx+M5i/NT4ThkyPU7KnWNJsS
	 etb8diYL+lz3Pqp6pOG2QQOxi7G5Nb9sovaCNOM60VxTSvBsRoAjBjigqgZzqXCAoKKcy
	 1aGGJ/AfAN6Xyn5lbwdaxpNK1b9/2SjrQ0h4qcguAi3aw/L3DmbS5eVNRM9GU+SndVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zZA53MtPEHcj3o6BloZm+5UI+OkSwpXbe+4F2MKXQP4=;
	b=24YvEuZWl5ALk1sEqJbs8gfCDKFPBv9iGTQzhYEwx8qesS5eYzRilRWpkRyB8ENShjxU
	 2MDQPE+PUOD/H653E7eH0l3tlO6sJ9y0tUa1DhuBsQqMJ6PM06ET/fqlQeMAx2oNj3cao
	 xVX/EMJuBqlLBJ7rd6KXoGVghDIEOTEp1vKMrjGlqEDWqHPFVv3zBvnShAvvjabpyFQH7
	 M+8iZPQEQYuK6HUbNcm2+7P+3gy6BzImfqtokW0AVa1eMF7n7ug296jVOJk86opbFcYSV
	 Q+0KTfDgqClL8cc7+yKw2W3fWlLugaqeiuBL6Zy6gfh4smbCOFdh1IElJauddlCJNaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UO3tTyw1;
	arc=none smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71A21606A68F
	for <phone-devel@vger.kernel.org>; Mon, 21 Dec 2026 09:35:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71A21606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UO3tTyw1
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3bd18f1513fso26218921fa.1
        for <phone-devel@vger.kernel.org>; Mon, 21 Dec 2026 01:35:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797845735; x=1798450535; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zZA53MtPEHcj3o6BloZm+5UI+OkSwpXbe+4F2MKXQP4=;
        b=UO3tTyw18fU5nkWJIZtmh+QpZ3DGTpENnD04uC6aWVHkC17VEI7+vhjx/NyxbHYIk7
         j7zPHY3ST+P+Sqsx5prJ6RrF+dCA0WK8/Bnpz8AqKljGxL3xryOSUITGxaHkFkNdIij6
         4qM60L1uglvcFvPsptsdh65LwiB4vtOCzThhp6Lm7wpyBS2RiOyNg/i+5GDShH5VvsaC
         srr7Ntd68hIkNX2jYEddq1ns7gFJlkoag3hWnWF8z801HCF/f6AyJltuyc8PnfmiJJFI
         pVlcJk5068U6++PowKW3tsx22CZb+Sx+7iXjYWikEkuwajJKuqEHVsmGqXRieEcBEIaf
         QDVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845735; x=1798450535;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zZA53MtPEHcj3o6BloZm+5UI+OkSwpXbe+4F2MKXQP4=;
        b=geB2FFKDlwQi6PCGGx0aVK+zryMMhd10UQ2T3Xga4wD+ZfR0m/25AoGZPmroPuDN+m
         7G6hQeUWhkXJdavmbPeaWaXwaP2ncygpXM625aBZCMUnFgmMI1n26/ZBO5U2yy23wlio
         E4rd2T+yY+AD52Son62lVNylC7zFABvs67Y5SwEF1G7lFjpcerqgPkZCbaW6X/N9b/wi
         BSbHogKrjDnsNvGPXhcZRk74R9RpYdlrFl4AtDSPNK5ssasNqQpLZem678RpRHorWRCb
         FYe2X92X9xEq2N9xCPxnbE1fPFrG34Ox/MI69VdIt8/pYroTsepue1A8ekZ8xntCGhR9
         /qhw==
X-Forwarded-Encrypted: i=1; AL+hErG1oN2g7Fktcoxdks83ssLShJO/g4DxYEU5C+0iAokQ4t5lrNdHOqkoacODsy2NAzrXQIyeSRPcgoeptQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEXZQr1G/XUq85IUSxdbbh/JxHWDPxaoVKY44cCx9pfmKUZNTSV
	NEPbBEtid7DfCbkxF8azkX7ZTALdql1YdOYHy4E48vVDgFzIkjiHHXh7
X-Gm-Gg: AZFdTZd24MrH7K6rW72KXXbcITt00Rl/1ShIelwIB1JAKi3CP3Ha7OC/Lici7Y+owel
	OR7+CE3W0auHpHOnfIuTQML4pMTbOkHrOuYSTJenFwPVDIk/jhj3bajrU+iDZJ2KGptvc8ZuqYk
	8JZpEHh5rfwAlobeR1WYOxxPNwm6u4LHWy0t3hmyknsQXewUf37j+v8vAth5wRyDyHYTakaeNvF
	8b9PPl3GQpRPRmXz1iRKBV50deyMmH4sACFTIHk4H4/zdH6A1RRx4SFPbmSEVKBmn5VvN+EveZO
	TZ4VIDqiOwqKyVraTLC6bNJKgpVRJ9LWicYF9qv6X7kG9Ysz+IEOJqx5P9yocdc0E2VGICdtyZc
	XgV18cddJsCQayrcrZu1hjF0SLNAXUrDJYegUQPNfBCKcZN0aGDrvSIRqmJ6zVLIsBUQNEAtRXL
	AXWdOtpiEaftubC/B4z0DtKt8OufvFy8EbjOCoCQXxLaxigAOEQR8ucsFUQ/kOTEm9V12SeQsW2
	3BdTu/SpiFq4XiJ7/KtFbuqiXwepEuONnfMTe3hvkA7nzO+rGSMAAe+aLsoP09Iak9+eu/mgS6i
	PAQKT1/VtsgHJP+nV9QalGr1WJCMa3NWuh8k5sDm7dCCTTahYdadd1BPkIBCmyspKOTCVSIjZr7
	uizweNsg/Je7Sb4w1eTdHDgxRT1c3UD4fqjQ2q/M4IXt9bCWGbZcNxLtB9ZvrwILLFqmvhYoGyH
	CTQsHF2QX25f7obbml7GISVgZhSW1BjysiyiAeuh1CWRYjVydR76zd
X-Received: by 2002:a05:651c:a336:b0:3ae:7d51:5e5a with SMTP id 38308e7fff4ca-3be7e60ce34mr15145491fa.26.1797845734401;
        Mon, 21 Dec 2026 01:35:34 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm17744891fa.7.2026.12.21.01.35.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:35:34 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Alexey Minnekhanov <alexeymin@minlexx.ru>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Lee Jones <lee@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org,
	mfd@lists.linux.dev
Subject: [PATCH 3/3] usb: typec: qcom: gen1: Use the 20 ms hardware tCCDebounce
Date: Mon, 21 Dec 2026 11:35:20 +0200
Message-ID: <20261221093520.3310571-3-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221093520.3310571-1-gabin278@gmail.com>
References: <20260926-typec-v1-6-31adc19f32c6@ixit.cz>
 <20261221093520.3310571-1-gabin278@gmail.com>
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

The gen1 Type-C block reports an attach after 120 ms of stable CC by
default. In TryWait.SRC TCPM waits only tDRPTry (100 ms) for Rd, so a
sink is reported too late and TCPM goes back to toggling instead of
attaching.

TCPM debounces CC itself. Select the 20 ms hardware debounce, which
the downstream driver uses during power role swaps.

Signed-off-by: Andrey Derkach <gabin278@gmail.com>
---
Tested on top of RFC 06/12 on the Xiaomi Mi 9 SE (PM660), connector
with power-role "dual" and try-power-role "sink", with a bus-powered
USB-C hub (Rd only). Attach report to VBUS on:

  06/12 + 1/3          1.0 s   TryWait.SRC times out, second toggle
  + 3/3 only           0.95 s  PMIC leaves DFP mode in TryWait.SRC
  + 2/3 only           0.63 s  attach reported after tDRPTry
  + 2/3 and 3/3        0.54 s  hub reported 41 ms into TryWait.SRC

Charger hand-over behind the hub and a PC port (sink) work as before.
Not tested with a dual-role partner.

 .../usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
index 9f473175b100..8c722ae9a406 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
@@ -76,6 +76,9 @@
 #define TM_IO_DTEST4_SEL				0xe9
 #define PBS_CRUDE_SENSOR_ENABLE				0xa5
 
+#define MISC_CFG_REG					0x52
+#define  TCC_DEBOUNCE_20MS				BIT(5)
+
 /* Interrupt numbers */
 #define PMIC_TYPEC_CHANGE_IRQ				0x0
 
@@ -515,6 +518,16 @@ static int gen1_typec_port_start(struct pmic_typec *tcpm,
 	if (ret)
 		return ret;
 
+	/*
+	 * TCPM debounces CC itself. With the default 120 ms hardware
+	 * tCCDebounce, an attach in TryWait.SRC is reported after tDRPTry.
+	 */
+	ret = regmap_update_bits(port->regmap, port->base +
+				 MISC_BASE_OFFSET + MISC_CFG_REG,
+				 TCC_DEBOUNCE_20MS, TCC_DEBOUNCE_20MS);
+	if (ret)
+		return ret;
+
 	/*
 	 * GEN1 exposes a single aggregate type-c-change interrupt, the
 	 * handler re-reads TYPEC_STATUS_4 to find out what changed.
-- 
2.53.0

