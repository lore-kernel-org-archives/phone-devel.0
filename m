Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796252616;
	b=ZoQqJY9gktf97dx4F2dQ8CuqaQJAVtgFM6vbPH+Q0emk7emRIreCrPDZcTRqw1d65T+a
	 I8AtWNMPc2ukk7YgRfMhwHzLA+H7fFqb9FzlFya7fp9hbS2GoGo1hjIYHqgt7BLn3gJjJ
	 WTCT9ezYamHeheISoPFt2JAYE/XDn9dV9z/QnN06aOEv414W9qLWKUeDhYWi18zCeSUOH
	 BySo3qJYhAwCuaL7+5REAm6utKQzY3QoXk+dogHaiXJui66YuqiqkNRl2gFQjCa8gX8Ea
	 H4IScoXbV+f6q2KGWv1Ji6J7JvQEBDSkCb4ve1iJur6/MdMMv5AR82d4FXN7UinI+IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796252616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QQVSJb8VOnA2+z1pNrJBvAxtKedZaXYdLVbw1iXj8/8=;
	b=4wS1WX8+Bi73aFl84TmV6LhxY/l/fi0ZXVsSf1LT7oT+wzaWYK4wzABK+hvrR+3xYkK/
	 i1049ptGb+BejP51aCop1oS94Id+izdB9pxKwKb/sbclMel1bThZgOk+Eue3VV+gnYDOc
	 p8DzcVDyF8jm94N+vJaedzhZzsZO0Jt9aIsCyrcd9Ty62nMA5mdTdbDczAhZscgOBO61u
	 AdYCq7kE3vAk+fIWxeuTckro4gIgX8KUtY3xkuSMxdbAqFet/aBaHqJmFdhN9aOZ8EKhC
	 jX96AzD0J9V67t2onktsWuPcdbBnc86ObksKR+EdLv4za4Q6pdMJBWneqgtqn/WUgHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="mErs/IHi";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CE92606A338
	for <phone-devel@vger.kernel.org>; Wed,  2 Dec 2026 23:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CE92606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mErs/IHi
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4aa5833c263so13021346f8f.2
        for <phone-devel@vger.kernel.org>; Wed, 02 Dec 2026 15:03:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796252615; x=1796857415; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QQVSJb8VOnA2+z1pNrJBvAxtKedZaXYdLVbw1iXj8/8=;
        b=mErs/IHixZZHMeEDEQuKXj9u3nSB/lMf5V/Py8MZibV51DZdHv/x5KbM28rtiAB7m7
         R2STcmcD7lXPWsdi9RfvL3P1SRRQz3xIMdqEOF0vxcGfD1/klG7CYg3TPVzlhhHPceYL
         tznC+F2tcW438XLNhnljomQbAWOFQitTyrgVUdOc8wzmbPnCTvlMfaCivcaIWn50LfGX
         8bE3EoFahRhg6dwb7izq6L91J49Z8u0xwnvT3lvQU9F00TWTKGL6KBS37nmH85ENNQAK
         UScZQx/zF/rF/ipBl+XkjGn2kdNvjZ2IALoiVAhCBSR1vzZ/rS2uchTVWDpZBJ/BXHe0
         0g9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796252615; x=1796857415;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QQVSJb8VOnA2+z1pNrJBvAxtKedZaXYdLVbw1iXj8/8=;
        b=Q3qjP7HEmUeAIUNP3J5d8v8snPk1rGVLJ1uwAajlKsMn5m52SJHWu/1AdCNFL1EVxb
         VdJcvIJHZkaQ852tB+sDoNE/vUGaSMDeIhKQJf1qEm4ZbSDCl8mWBo07ckeQ5NN1e0My
         6YnxIWt1/aLvYu3M3F3VHFtc4uLlvDHb8n3VxE2dwSj5i3VKVqNdbNXWgWS8llBb2wEF
         uFBQuUHmC4HKZhbk1bKAArA7zhtLcexz4CanUFc9kfAHr/K0Vkv94VRWMSa3sGUIm/nP
         k7hLsD7TDPZctVaBkICO1bRcCgWo0HKJIwK3vksQqBTK71VEsKNki1gCz5sfc2ZCP9Xl
         xm2A==
X-Forwarded-Encrypted: i=1; AL+hErH5SNZK66FeGjg1a5KGde3idOlChSj8ylt/1pS1UHvTkmE2E31RMHM1z4tGZ6gMNaQI3b/PDFQOVfrE/A==@vger.kernel.org
X-Gm-Message-State: APuU4Z8uBsOUitWx36w9OkTeJ8iIJRd6alxaFskpXd7dzQrQRw9svBfH
	DbgTh8jVeOhiZ6Nw2wt1dx+6Ohz2vs1s6SNjU+IoU7+DAaEwxT7SioZe
X-Gm-Gg: AZFdTZfh/TcZlLyFGQid7eusdKA87yistcVhSVSrSHWFJzdcLGrzjIjp5nXcTvBv1LT
	t1fI2OAYaUbWQsEwPaQ/wmqLn078ffsQPizyNuAfXke0wzD/jBShTAqVKFopPMhZgQVq5Ah/I2p
	JWa2AUgsWjI+sExK0E+pcllS1nnwvcxh/1S8Z4eLV0lQmGoSQSbLQV4yDqXh0DSUnsRMIleZYOh
	qemWCB25v+ssvX2oS+IO9Eb2Bm3T9BTjiBOiLbgCVL/fqCn6ODB+xcrN5fCXtSPcgK0gU3xhFMM
	cSyOABM9D3ak6T6ZpJbFCqHiAJxiDhQ69mX28AXwnpwyhroHOT3o+zn/6bVvmjZA0jmEs3U+uMG
	uJ9HKlkUqfbgrqQkDpN0W7JS3UlQIChJfg+ffk1NW7tnY/pu1P7NUnjBNf+knAfoiKhphRbA6yL
	obsslESi2xho/Hb0hp7sxU1tSywjr3VFyQUvnso+eZM9a3Bo9U/BAQztKJiNtKuuvWATpoiR34Q
	98eWAJ2lZwGU2m8eMcxNT77qxGYvOb3JQMqW0v/odj2g9H6MBUkPjwa6nbe3dhszGbgbZTtgWp0
	6v++NveKiujOX8H9gpspIDnoGMzB3cFSQh59Peys
X-Received: by 2002:a5d:5888:0:b0:48e:60ed:b012 with SMTP id ffacd0b85a97d-4abb514607bmr79409062f8f.57.1796252614936;
        Wed, 02 Dec 2026 15:03:34 -0800 (PST)
Received: from unknown.m0rf30.ray ([2a02:b021:8011:256b:d13a:b0f2:c168:28e9])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm81180838f8f.2.2026.12.02.15.03.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:03:34 -0800 (PST)
From: Gianluca Boiano <morf3089@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org,
	David Heidelberg <david@ixit.cz>,
	stable@vger.kernel.org,
	Gianluca Boiano <morf3089@gmail.com>
Subject: [PATCH v2 5/5] media: ccs: Apply rule-based manufacturer register blocks at stream start
Date: Thu,  3 Dec 2026 00:03:02 +0100
Message-ID: <6d953564d6a05776da4513e7fdbfdaf4132d06c9.1796251498.git.morf3089@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796251498.git.morf3089@gmail.com>
References: <cover.1796251498.git.morf3089@gmail.com>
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

The static data rule based blocks were parsed but never used. Before
streaming, write the base manufacturer register set again (undoing any
earlier rule) and then the manufacturer registers of each sensor and
module rule whose if-rules all match the current register values, e.g.
binning_mode, which is already written at that point. This lets one
static file carry settings that depend on the readout mode.

Tested on a Xiaomi Mi A2 (Sony IMX376) with a static file whose base set
is the 2x2 binned mode and whose rule on binning_mode 0 holds the full
resolution deltas: both 2592x1940 and 5184x3880 stream correctly from the
same file. Without the rule application full resolution output is corrupt.

Signed-off-by: Gianluca Boiano <morf3089@gmail.com>
---
 drivers/media/i2c/ccs/ccs-core.c | 72 ++++++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)

diff --git a/drivers/media/i2c/ccs/ccs-core.c b/drivers/media/i2c/ccs/ccs-core.c
index acea07d90..db98590c1 100644
--- a/drivers/media/i2c/ccs/ccs-core.c
+++ b/drivers/media/i2c/ccs/ccs-core.c
@@ -1620,6 +1620,72 @@ static int ccs_write_msr_regs(struct ccs_sensor *sensor)
 				   sensor->mdata.num_module_manufacturer_regs);
 }
 
+static int ccs_rule_matches(struct ccs_sensor *sensor,
+			    const struct ccs_rule *rule)
+{
+	for (unsigned int i = 0; i < rule->num_if_rules; i++) {
+		const struct ccs_if_rule *if_rule = &rule->if_rules[i];
+		u32 val;
+		int rval;
+
+		rval = ccs_read_addr_8only(sensor, CCI_REG8(if_rule->addr),
+					   &val);
+		if (rval)
+			return rval;
+
+		if ((val & if_rule->mask) != (if_rule->value & if_rule->mask))
+			return 0;
+	}
+
+	return 1;
+}
+
+static int ccs_apply_rule_list(struct ccs_sensor *sensor,
+			       const struct ccs_rule *rules, size_t num_rules)
+{
+	for (unsigned int i = 0; i < num_rules; i++) {
+		int rval = ccs_rule_matches(sensor, &rules[i]);
+
+		if (rval < 0)
+			return rval;
+		if (!rval)
+			continue;
+
+		rval = ccs_write_data_regs(sensor, rules[i].manufacturer_regs,
+					   rules[i].num_manufacturer_regs);
+		if (rval)
+			return rval;
+	}
+
+	return 0;
+}
+
+/*
+ * Apply the manufacturer-specific registers of the matching rule based
+ * blocks. The conditions refer to registers that are already set for this
+ * stream (e.g. binning_mode). The base set is written first, undoing what a
+ * previous stream's rules may have left in the sensor.
+ */
+static int ccs_apply_rules(struct ccs_sensor *sensor)
+{
+	int rval;
+
+	if (!sensor->sdata.num_sensor_rules && !sensor->mdata.num_module_rules)
+		return 0;
+
+	rval = ccs_write_msr_regs(sensor);
+	if (rval)
+		return rval;
+
+	rval = ccs_apply_rule_list(sensor, sensor->sdata.sensor_rules,
+				   sensor->sdata.num_sensor_rules);
+	if (rval)
+		return rval;
+
+	return ccs_apply_rule_list(sensor, sensor->mdata.module_rules,
+				   sensor->mdata.num_module_rules);
+}
+
 static int ccs_update_phy_ctrl(struct ccs_sensor *sensor)
 {
 	struct i2c_client *client = v4l2_get_subdevdata(&sensor->src->sd);
@@ -1993,6 +2059,12 @@ static int ccs_enable_streams(struct v4l2_subdev *subdev,
 			goto err_pm_put;
 	}
 
+	rval = ccs_apply_rules(sensor);
+	if (rval) {
+		dev_err(&client->dev, "applying rules failed (%d)\n", rval);
+		goto err_pm_put;
+	}
+
 	rval = ccs_call_quirk(sensor, pre_streamon);
 	if (rval) {
 		dev_err(&client->dev, "pre_streamon quirks failed\n");
-- 
2.56.1

