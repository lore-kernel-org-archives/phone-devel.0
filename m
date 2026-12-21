Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845735;
	b=jr2RPVQbju1wJ0Ex6UaHutqK/LihAWsmFBbPPLbGBHknS6axt7pUyDcfd3j3S+gYRzOK
	 quNqSM93hi+fga1/tYGYkdip4Kwtmj5oFHmo69LG9NA47OQU5jw6h8xTZa8RXCGdBhcvb
	 fA4wJvGzBYi6r3wNvrXtFzSWiXc4uVHP+OHeeZbpmo+EWcLTW/p/S21Xu14Z5sWHJd6pi
	 5mCIWmKr0T7bBmqVFy77Iib6EdiYbQDLrJuF/3zjofWki56MKn4M4Kna4nmoOnSHYKSx0
	 lsx6FNTYQqDjI9DwNj4MWRLbCajV0FR487mz2q7MLDWa330S3KiKOCOFRLO0E5H3qoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RvwY819Cwj3m+rfHI24hogzywyohuLLoE4K1m2icghI=;
	b=QGWaorg8VFM7ZvTxCbQ7AOAvvpTFN99SDVbym5/qL5QMzR9a+DUI+yEgY7cdVVwWgpKs
	 HmXlHedlnRep0gknclY8VtB/nnsm7dE/lTAv7SWnl6EJMjuw4QFd1OS4W0TV+Ovk4NZ4A
	 Pny1uqbElD6CLKh4IAzVPsf3+lDkR4WLWz6hL+zi7AXFA0tARXGmKT4DQ/DVvVu49XEo9
	 Pev75lUbqKDqxEVkYzGDmbPz81CJplNv50CNwI1GdzZsHDypao3s3afWRs8QWVwIHgz7F
	 26LTigrw7U+WKX31yng02C4mcSNFsb8tc7DPoEBPipt1fLBQbM8ql9S2Tnz+DrR8pJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YLUndYoG;
	arc=none smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22214606A682
	for <phone-devel@vger.kernel.org>; Mon, 21 Dec 2026 09:35:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22214606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YLUndYoG
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3aff86b9d91so2203451fa.2
        for <phone-devel@vger.kernel.org>; Mon, 21 Dec 2026 01:35:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797845732; x=1798450532; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RvwY819Cwj3m+rfHI24hogzywyohuLLoE4K1m2icghI=;
        b=YLUndYoGaTbS57bJ+TGBhiCg+gtvhAKOVHiZWS4It3Q8ISFSKW7t4MszX5az5B7joF
         6Ho77lRW3S3dEHxYuAblahRm9+0WcYSneJOl9X69iCl5GkDYGE6kSV25iK6X5uvO8Rol
         iE5XSn/bmq4kUIsqdyNEcWVcKHVkGDbNe+lAcoDAlQ88GcyZpwY76ldC/bxh3imp/H0G
         QYW4qkk+zkKgUbuk3N5pc1oBlVosJ1QRJYWm9V0cqHucvCx0VisXTb+RTH2P536SZiR4
         vUFP09VWQJfaiG3ZqoKXnCnbmrpvjM+DgLIVD60U/1HHGomHwM1em5baGyfvGdxv03Xk
         XH/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845732; x=1798450532;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RvwY819Cwj3m+rfHI24hogzywyohuLLoE4K1m2icghI=;
        b=ubPvCVEJ9+pXg4PsS4sPa4WluI8zTkCaXNwjhdUy9sX2vStoDpZPOkHzR08wUctg2i
         lWEvXigKl5KCzNVkXZAGAhLlu35URoLhujxi3PuA0Tse/VEVN6A4AFBTQIijdRfRfgvI
         wafPC8Lx4AOxkH1mTFjhrqmAJWQi4nknD1Gf71lskL68iV4jgBkIHUVIm1Z69GzOJbqv
         Zyc3QvMBPMGaqhurPJyYrK8AP6RLYqgV+Lnrf358FwyhngE6UWOVGlyWPSZGdXaTuvHN
         Do4ER8rj2TmEJ9MLaNs40rbu0CG14wt4D7WfUkNnQ1gv34MUOlIOrRJRiY/7VqmbbmH5
         VV9Q==
X-Forwarded-Encrypted: i=1; AL+hErG6VxOkxBasV3q9nN0o/hRaDk9gyKX6mWaZUeWuDAltgvwdA6wA6zt9hzCSq3+Yrw5qcAK3a5YMhJqhYQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF7DHaJ0nXS85fBYPxokWgQtdz1qwIXSdI+xMh9WfBmMr7vA7un
	IXsNU01M+CRwfemj+O4RFCL/lkJ9ksTXR/GzDTzDW8Iz5jmL8kn1fE7l
X-Gm-Gg: AZFdTZcgVP4zQLQMbOXzM4vserh95LinpdcjEZjOsjHwLS+7TwlCnDTseJcT9FP7i5S
	dayu5LdNdVzATzAUSgNyi/wsTPjLNvY24JKR9QLACXhKSqwnJt52a+7fJGsF+lDROrzQzzEzkY7
	hoZByh2qjFmq0CBHH77v2N7GgPChpESV4ShEjScIKJMovFnM65y+g0nWUuQz1s0G0JhM3ZnH3cn
	Kkxp2Y0Ug92e4jVp8JDPRwW0ZRM4TcAPwgIe0gx3BZXzsDSZuuYj7gs7HNyZviTT2AILRVu+IfG
	JblXET8GM/yWMUdTmhSS1F+TnW41LAno5HTNQfVAxUseKMsyK4rsLsbcE6IopFtxD4c7+Y58t0+
	DmiY0zwdDaavcYMws44Qm6aodHZKIe9XxqmSeYme/zjJg6TW20JP2UuRpwDJlFuBU1OiJfdiWLm
	L/zJrAW1TvqQ2fY+6NsV2sxAAmZQGRys64noW/WCWIiHBUpOmmyVpzXJyZMK2kGJDlfaZ6o3c8m
	GdroWIyehmyC4BrGgDc4Zh9tTolMLkYXW35+uG8k1T8Dzrf6X7O049n6GVuNBOOkvkQTjwIzKPX
	mwaqQTNjLbZ5AepYhfNR2jyxhUtZ/o0Ji/nbhP4GRPCE59fpc5aECfMuTXcQxlDGNoH+1oS1GgZ
	A6xz3AXcTU/iUAkT8cojO9rRNfB1vgMVhdOFnD8fOX3Ng+KoZHh03VGmYUC17infzUgmlx1FAZp
	idV+Witzsn6I9cAp35XRGdmccMhqP13Ebn5jMWqELu3WgKviJxkMkAJQ==
X-Received: by 2002:ac2:5f02:0:b0:5c5:80ab:f508 with SMTP id 2adb3069b0e04-5c580abf564mr1104464e87.30.1797845731888;
        Mon, 21 Dec 2026 01:35:31 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm17744891fa.7.2026.12.21.01.35.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:35:31 -0800 (PST)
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
Subject: [PATCH 1/3] usb: typec: qcom: gen1: Report a partner attached before toggling
Date: Mon, 21 Dec 2026 11:35:18 +0200
Message-ID: <20261221093520.3310571-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260926-typec-v1-6-31adc19f32c6@ixit.cz>
References: <20260926-typec-v1-6-31adc19f32c6@ixit.cz>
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

gen1_typec_start_toggling() disables the Type-C block and enables it
again, but a PM660 that sees a partner across that keeps CC_ATTACHED and
raises no interrupt. If TCPM already saw that CC while it was not
toggling, it then waits in TOGGLING for an event that never comes: no
partner and no PD contract until the cable is replugged.

This happens when the port is registered with a cable plugged in and
the CC comes back during the port reset, for example because the
charger driver, which probes right after the port, rewrites the power
role command bits. On a Mi 9 SE it happened on both reloads of the
driver with a USB cable attached.

Read TYPEC_STATUS_4 after enabling the block and call tcpm_cc_change()
when a partner is already attached.

Signed-off-by: Andrey Derkach <gabin278@gmail.com>
---
The change from my 19 Dec reply to 06/12, as a patch.

 .../typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c   | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
index b4e3e49664f9..84059abe44a0 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
@@ -399,6 +399,7 @@ static int gen1_typec_start_toggling(struct tcpc_dev *tcpc,
 	unsigned int role;
 	unsigned int try_src = 0;
 	unsigned int try_snk = 0;
+	unsigned int status4 = 0;
 	int ret;
 
 	switch (port_type) {
@@ -440,9 +441,23 @@ static int gen1_typec_start_toggling(struct tcpc_dev *tcpc,
 		goto out;
 
 	ret = gen1_typec_set_power_role(port, role);
+	if (ret)
+		goto out;
+
+	ret = regmap_read(port->regmap, port->base + TYPEC_STATUS_4_REG,
+			  &status4);
 
 out:
 	mutex_unlock(&port->lock);
+
+	/*
+	 * A partner that stays attached across the disable, such as a cable
+	 * plugged in before TCPM's port reset, raises no interrupt: tell TCPM
+	 * to read the CC state.
+	 */
+	if (!ret && (status4 & CC_ATTACHED) && port->tcpm_port)
+		tcpm_cc_change(port->tcpm_port);
+
 	return ret;
 }
 
-- 
2.53.0

