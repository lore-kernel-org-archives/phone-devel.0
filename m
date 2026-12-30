Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640118;
	b=zXN+dfmUP/UG/AMMFJiQYtrnTGnjaiObVbEsojwpeTHw18Fvz9dJaIvOs1uRzsNRQzKq
	 unAxP4NnEuSuRcPI/guc0idmGG5z70mDJ0VvyFHe5PjQuDk4v/9xiSFSsn/2MtIjDxhzS
	 WL9POmo5hdJEzA50s2jJbUduAeBXhy/8sAXyMc69P483T7aq6RDNCnImeCKh+qAs4nmgx
	 2YWI29E/4sw+7Qw/2rS+O3Qlm/PTE9LmU/qsW2iPTuSdFRwGxeeXW+O6oKqwhspMXDNFW
	 /KKmbBSKTpqkYKcfZID0ApsS6w6xQKcJxmN+fi7VhlvX2kQrnRJxQdBBec9rXs7yhDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zy75J6Iyp2RgFMufrs5xoQSw1Hq+bCqmeMviwaHFejA=;
	b=oWcTv76Lj5RwCUAlaYfJZt8O0RqEDAo2JVBPwTDalm432cTZ0hHqIAE3uDcsoIQRXXSL
	 SzevUpS1nfBHIx+K2XSY6k7W9pqXA/yrMIOg+9CPq1DW11IlroVvLT4cC7SzD9LZ4kfDb
	 Qa7uhUX8oP3YmTK6al6QBqowKPKKQuz2jp4nzqpgYCiKxwbcMPajLl4I7/0snq2ofq8dx
	 O/RP1m5y/WlfXs/ELJx/5YnThNgi2kNZrwyhGHycVujLkroZHyNOfDaLB27RB7Nt5n2Rt
	 GRTGVRCqXgYL8Q9GICQnuKiskGP8ay43WGER24YulaSgUe7YT4jEf2J9aPHO9OufJDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m7Tepke6;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F47D606A682
	for <phone-devel@vger.kernel.org>; Wed, 30 Dec 2026 14:15:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F47D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m7Tepke6
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38d03109f4cso3242402eec.0
        for <phone-devel@vger.kernel.org>; Wed, 30 Dec 2026 06:15:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798640117; x=1799244917; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zy75J6Iyp2RgFMufrs5xoQSw1Hq+bCqmeMviwaHFejA=;
        b=m7Tepke6baHs1sLfN+CNs2aJ8F9DYlaNziV5SI2WVDsf0b+DOpS9XYmcHJtmOC3ZgQ
         PWGkf6wgDR1fUMdmeY7HjeBloBDPngtQfcW+NgQwRG5lPy4u0aKyvpv9wJo173X3XKAP
         EJbq8HfXDnfwsUeQHo+xAtWHoffJ8RIx6g6kxoyA6cqxJ7CH4oBVsZF7EHvx1hHu7sA7
         tDvImvZe8fcn4JkNGj6HXpycsB4C06oXhRpWvSOiCn/c047hD08+USmpEHQPgNw5LcXN
         TPCkzav8RRRixIiCDXH5GA0qAnjgdcOBVMnOUYXvpdG0bLuipYL+kaWmBH2/zeIFpw24
         hWpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798640117; x=1799244917;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zy75J6Iyp2RgFMufrs5xoQSw1Hq+bCqmeMviwaHFejA=;
        b=gwNFdzrn4ROlUnT9cyrd0bGp3J4aUBR8BIwQjwq4HNe2mOSl+1HSpJJJzyZQddlB5j
         gj632y5LPAKTv1kRjQZfwxj2KscWC044e3GMRudFAdHIDqAio6IMMKPstNobB+VTqaC8
         pqdNlXK0VDdt78IhWlpj4UREcTISeg4/5IS2QExP45EJ1sP/IWSVQgGq/OOI3aO46DtC
         gBZvKz4gok+kXryqMKu5nSfLreMj+FJUmEhR5CMxhVCojkGeYzidb7+V6hpZ66ONaW8I
         AR9Ctj6vz50pBjKiLqrgZ2jLY9+B4PDoZl11NW/U0btohmbMSQiDwATFCmsVjwf7Kq6b
         FHDA==
X-Forwarded-Encrypted: i=1; AL+hErHKGRVOWFHOZnSgCV49vo74vPlfP+Dr05jIEUZ94nz5M/gDMEmZ6ZubUXcMSvHq1q7QF3Veev1E/cMQmw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHPOeS0F/neRQ0nn2Ceng2pDsc092zZTM/1/M2BSeln/YLRlL1w
	dzLT5pQluelwYc7lueDW14o+nM+lCFwd2PT4LGAQSU1G4okn5kgik/ts
X-Gm-Gg: AZFdTZdf7WLxGox3y0ICCQzTLdAtH8htixgYy0hH1MlqxcWfCHkGZqB02DH4t4tkVye
	mm+dPn0DWHX6IM/8YQs7AnWYNldsdKmujdXY7lqx3nbLnzbFqlcilRmH9c6ij6ryWiYL/4HQkLX
	yZkzRjDMCNlc7zuK26VD21zfuVQvQbP3WeJ2/iWhQ0T4Bhw6wsnpxQXH5uF5HTbN682YP5Z3ybg
	7vgWxH89r2SITt9QQzQEtMf/trZmPPsByoVp7cT4M+gphC3lFs2aEcXZbylbv7lz3dVuoEizdGG
	rgM1Y19ORk2SZhl0LMG8fQCsnFtEwDFJlMhwb0a8QtZWMcQNvTywypX5U8jEl3zh5xlA3lEMo8w
	1RhBFEBQQjqPPFBHUiR8Ysc15vvmdNDDNLbFYhXe3TGSbvViIu722faYZsAQTNOFYfUZmybp4Qs
	kPql5OPcdq03UaOs0lomPzs+IDfEbiunK8VrwRIC1A8aODVhZWtRNoWh9pTeLbito8+ilcjU74p
	/pPCoayC1a6kRhnDFeG4bty32B/SUWZRe7CHWH4odxDb/Wf6AfkUJmGSjFx6K5VfDx5I0piOLl6
	QZHDC7wMa9qyOxoJCHeZBqP4vvlYnLV+HneU+sxCuKFudhnl+1ctrDdx2RE=
X-Received: by 2002:a05:7300:e686:b0:382:61d0:f375 with SMTP id 5a478bee46e88-38b18205cbfmr42577473eec.7.1798640117204;
        Wed, 30 Dec 2026 06:15:17 -0800 (PST)
Received: from predatorphn1671 ([124.123.83.182])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm87911856eec.15.2026.12.30.06.15.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:15:16 -0800 (PST)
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
Subject: [PATCH v3 3/5] media: i2c: dw9719: Add support for DW9800W
Date: Wed, 30 Dec 2026 19:44:01 +0530
Message-ID: <20261230141404.155589-4-123v.mathesh@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230141404.155589-1-123v.mathesh@gmail.com>
References: <20261230141404.155589-1-123v.mathesh@gmail.com>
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

Add support for the Dongwoon DW9800W VCM driver to dw9719. It is
register-compatible with the DW9800K (same CONTROL, VCM_CURRENT, MODE
and VCM_FREQ layout; no INFO register) and uses a default VCM switching
frequency of 0x60.

Mask dongwoon,sac-mode to the 2-bit field width for DW9800K and DW9800W
so out-of-range devicetree values cannot overflow the MODE register.

Tested on the 10or G (Qualcomm MSM8953).

Signed-off-by: Mathesh Velayudan <123v.mathesh@gmail.com>
---
 drivers/media/i2c/dw9719.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/media/i2c/dw9719.c b/drivers/media/i2c/dw9719.c
index 5d5da0439dba..740802720ddb 100644
--- a/drivers/media/i2c/dw9719.c
+++ b/drivers/media/i2c/dw9719.c
@@ -70,8 +70,16 @@
 
 #define DW9800K_DEFAULT_SAC		1
 #define DW9800K_MODE_SAC_SHIFT		6
+#define DW9800K_MODE_SAC_MASK		0x3
 #define DW9800K_DEFAULT_VCM_FREQ		0x10
 
+/*
+ * The DW9800W is register-compatible with the DW9800K (same CONTROL,
+ * VCM_CURRENT, MODE and VCM_FREQ layout; no INFO register) and differs
+ * in its default VCM switching frequency.
+ */
+#define DW9800W_DEFAULT_VCM_FREQ		0x60
+
 #define to_dw9719_device(x) container_of(x, struct dw9719_device, sd)
 
 enum dw9719_model {
@@ -79,6 +87,7 @@ enum dw9719_model {
 	DW9719,
 	DW9761,
 	DW9800K,
+	DW9800W,
 };
 
 struct dw9719_device {
@@ -144,6 +153,10 @@ static int dw9719_power_up(struct dw9719_device *dw9719, bool detect)
 			dw9719->sac_mode = DW9800K_DEFAULT_SAC;
 			dw9719->vcm_freq = DW9800K_DEFAULT_VCM_FREQ;
 			goto props;
+		case DW9800W:
+			dw9719->sac_mode = DW9800K_DEFAULT_SAC;
+			dw9719->vcm_freq = DW9800W_DEFAULT_VCM_FREQ;
+			goto props;
 		default:
 			break;
 		}
@@ -189,6 +202,8 @@ static int dw9719_power_up(struct dw9719_device *dw9719, bool detect)
 
 	switch (dw9719->model) {
 	case DW9800K:
+	case DW9800W:
+		dw9719->sac_mode &= DW9800K_MODE_SAC_MASK;
 		cci_write(dw9719->regmap, DW9719_CONTROL, DW9719_ENABLE_RINGING, &ret);
 		cci_write(dw9719->regmap, DW9719_MODE,
 			  dw9719->sac_mode << DW9800K_MODE_SAC_SHIFT, &ret);
@@ -444,6 +459,7 @@ static const struct i2c_device_id dw9719_id_table[] = {
 	{ .name = "dw9719", .driver_data = (kernel_ulong_t)DW9719 },
 	{ .name = "dw9761", .driver_data = (kernel_ulong_t)DW9761 },
 	{ .name = "dw9800k", .driver_data = (kernel_ulong_t)DW9800K },
+	{ .name = "dw9800w", .driver_data = (kernel_ulong_t)DW9800W },
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, dw9719_id_table);
@@ -453,6 +469,7 @@ static const struct of_device_id dw9719_of_table[] = {
 	{ .compatible = "dongwoon,dw9719", .data = (const void *)DW9719 },
 	{ .compatible = "dongwoon,dw9761", .data = (const void *)DW9761 },
 	{ .compatible = "dongwoon,dw9800k", .data = (const void *)DW9800K },
+	{ .compatible = "dongwoon,dw9800w", .data = (const void *)DW9800W },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, dw9719_of_table);
-- 
2.56.1

