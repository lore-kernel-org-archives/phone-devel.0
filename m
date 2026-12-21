Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845735;
	b=jkQsLCHf38LkcVsPG+aeIU9n7ls9NNbEA+CegskYHmSlh03gsE4VxOfPYWJdq71i9qL6
	 1nPGd6cmpdUuDQ6bXOFLb2x+G8auGoWNwQkCDpvkij5ihFnQMtMKzMmZXMfrT+XdU+H2e
	 onvoC0s5BwV+x2UzgYxZZPYvVaH8ns/bEIyeutt0rvbA3UKXQRPKdIQHq+EwJXDFoMWkV
	 z0/VqXRFLt6fRPORrNBnzMnt6QgDxtMSkgQcb56w7lm10/zEIqDRCSIXTDdLdytu+zOtr
	 +nDyB0aJwarADaB9Ms/63hTMufBP/z428KGOYpOyXuUEy8OAJ/UEeXhxvj2Khmj2eEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DQQo2uWM7Ux6wuMetoIMc9KGLyRD/cCSf4QYaT/X3oA=;
	b=nZpWXXyORkxMbHXmQfqvTUQVEqjJGIdRtu9Z1zakl2dom+XwJlJAZczg8mI4EKMB1YXJ
	 E+QrkNhz7Nvo2U3njWEmOkFrNR4rrEL7OiLk9tBiv54f1BOMWkteTfx+OzWae13akK9qt
	 CMR7fDa/msQdw9y4SNtoW3Eagcn8PW670BFUL1lvsGFJ1I/OLz5ULLW/WlerDu1B23rGt
	 dOr8FtIbBt7gvYq5V5qU3jIVPiXpMG7PnbpQQTT3dPhwzBM/v8mZFBXXXeMRs5rwwqX56
	 c2aMs0/GYWOCng4otsSR2H7LKTkitWGnLBLhfvdpsTlaRkNB/aM/x4YAqOi6dPMqWGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="X/62B/2n";
	arc=none smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C934606A68A
	for <phone-devel@vger.kernel.org>; Mon, 21 Dec 2026 09:35:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C934606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X/62B/2n
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b04c79c9b6so22860321fa.0
        for <phone-devel@vger.kernel.org>; Mon, 21 Dec 2026 01:35:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797845733; x=1798450533; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DQQo2uWM7Ux6wuMetoIMc9KGLyRD/cCSf4QYaT/X3oA=;
        b=X/62B/2nDrA6ymvK8bDIssDHlqdI6eG6dXdw8odFIUc+1xQBv/qF0HadBy9oCKmBOx
         VuYicb+lgDgzK0rrn0FX7LyqwUXrnEyk3G6bUgzhey9fAjsAp3v+vzj3AKTOjCmbmYeV
         ZB2ppvposPtBZGZtfoIGu/4ZpkOa2KJk/CnoeJ6N3BfJQHUXUGr+adehBqliokMucsLj
         Vvd8Cmx/P3yHpqKR/cwMzCbXCyYmboZZabNEAOuofaR3vt7JicWTotDzEsOmHCF13N1e
         3NaAD4AjDCG2mllUZpGDHtFqbSbUDwp3Hwh8+wSFwwxbXnA6M+pb4f1r+wM4CxVcWMLX
         mwuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845733; x=1798450533;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DQQo2uWM7Ux6wuMetoIMc9KGLyRD/cCSf4QYaT/X3oA=;
        b=mQ9CHKDjTB9gyVaQQ5LzqymLxQXJ7sNV3wusBRHeHL6pJJVQZX3HzqE/vXxgs3tpZO
         XdWS/YluxS4dp0oGvk0dM+mPB2tOL8DsSmjrNxb8bEZaAsVzU974/6qVpXTdpuQu3Iom
         hseBwodRdxK4s8RSrvOGo9rpt/rtieVFos82Kx6gQno+8T1ZocttxHL9/o3AllhALwZO
         hJFq2QhdxJSsDG3IE/EJ3K95Y6OdK7PZdt1IdbQKn6Fb84w0O8URGgqEkC19uuXMdyI/
         3cdoILdmanODZq3rsQ/jD7skTgIBe5dIp3KgWkmMuJULDxSTQ8NhVufSRQ2EHf+Fs7AB
         ZXMg==
X-Forwarded-Encrypted: i=1; AL+hErHcH2ULAZLKHJn21MP8RB/N2xa5chEJ/KsdEq88b4JymE28rkI0jX4ooDFCQda0Ii89xQd+KQvBvonc6w==@vger.kernel.org
X-Gm-Message-State: AB4q+uHYPjOt/wTf2GRjR34Kl+XJzha+TY7Nm27WIROhTTnzq69nBqBd
	E1WpxAuSTYqZhnN0RKs/mltc0E+rudfX4qQltPdXdM2r3TE3X0BoB5uH
X-Gm-Gg: AZFdTZez1WeqbnDu/bU8dtxJWxVGuNk0TWwzeNNE/TVVP/ajjeMiRf+DCQ2rF//HACD
	Z6TeEZBqZGrZ4Dxkhu9mHdXdq3ex7gPvGgV0jOuGgjOXUTrraEa+bSPRUaNMR1QHSr8+VVup2Ni
	rIWBNBEOmOVs2Xofu7TB/0qMenyp4XoSGbmwVZCz1zcszCCYfZu85qSkZeJ+VMR7GKJqFMNDBT4
	fvNb5MTcTgpyezpuEiUjduBAGyw13KCDNJTbzxZ7hy434Gj9fT9iTsG9RvAo1CkOsfBHlOrIb7k
	dxpIbeqg29xGcOIgPjEfLRl04sYmUtJHJ0kRq1q+uUMh3YlEUNqQaoBZQmKlXMNoncDkNotyNqe
	pxy9vifJsucABR48oNeyKi6VfRvn+eunPBKqh78kHfdIHhzPVRWp7iHsSNgxjQ10J17YNR3wAze
	3V1LXoOaTTOt8esWayqvsoE734yIHXysD6SEaKzaP6UYBjhKloeM+eQULp5FQKw7rq+XkEFIUfi
	mva9eLGGQHmGuU9kZHV34mLrFhySr9fSlLkIxWFfLu+H5U6NqlSn44GDVBKY658JQDUyYf17tZY
	lRiRyJzHb91OGW/AvZHQhu6UpfHsyJ1S6axBzwZDEOJvSRQbYDwGHdVZoz7h44MLYUpWo5gKC04
	+Vx1ahFmRP7nAMswza0Vu8xlxOv+UYgUeJyLHSZptZkesyCg326uHIxDaYlRA59ag3OO+qWZ4/g
	Koju4hX+JPA9mZHiKV+sWAl2/TLVhoyi6aM1zbkeA5joeRxTKOI3pWb1eSxyNJyYnJOKHNEqxJL
	A==
X-Received: by 2002:a2e:be1a:0:b0:3b0:318e:2c9b with SMTP id 38308e7fff4ca-3be6cab3b7amr13001291fa.0.1797845733147;
        Mon, 21 Dec 2026 01:35:33 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm17744891fa.7.2026.12.21.01.35.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:35:32 -0800 (PST)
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
Subject: [PATCH 2/3] usb: typec: qcom: gen1: Leave Try.SNK to TCPM
Date: Mon, 21 Dec 2026 11:35:19 +0200
Message-ID: <20261221093520.3310571-2-gabin278@gmail.com>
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

start_toggling() enables the PMIC's hardware Try.SNK for a DRP port,
and TCPM also runs Try.SNK when the connector has try-power-role =
"sink". In TCPM's TryWait.SRC the PMIC then sees Rd, starts its attach
debounce and leaves DFP mode by itself (EXIT_DFP_MODE in
TYPE_C_STATUS_2). The attach is not reported within tDRPTry, so TCPM
goes back to toggling and attaches only on the next cycle. Hardware
Try.SNK also delays the first attach report by about 300 ms.

Clear hardware Try.SNK and Try.SRC, and leave the role preference to
TCPM and try-power-role.

Signed-off-by: Andrey Derkach <gabin278@gmail.com>
---
 .../typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c   | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
index 84059abe44a0..9f473175b100 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
@@ -397,8 +397,6 @@ static int gen1_typec_start_toggling(struct tcpc_dev *tcpc,
 	struct pmic_typec *tcpm = tcpc_to_tcpm(tcpc);
 	struct gen1_typec_port *port = tcpm->pmic_typec_port;
 	unsigned int role;
-	unsigned int try_src = 0;
-	unsigned int try_snk = 0;
 	unsigned int status4 = 0;
 	int ret;
 
@@ -411,11 +409,6 @@ static int gen1_typec_start_toggling(struct tcpc_dev *tcpc,
 		break;
 	case TYPEC_PORT_DRP:
 		role = 0;
-		/*
-		 * Like the PM8150B backend, keep hardware Try.SNK enabled
-		 * while TCPM owns the policy state machine.
-		 */
-		try_snk = EN_TRYSINK_MODE;
 		break;
 	default:
 		return -EINVAL;
@@ -423,15 +416,19 @@ static int gen1_typec_start_toggling(struct tcpc_dev *tcpc,
 
 	mutex_lock(&port->lock);
 
+	/*
+	 * Leave Try.SNK and Try.SRC to TCPM. With hardware Try.SNK, the PMIC
+	 * leaves DFP mode by itself in TCPM's TryWait.SRC.
+	 */
 	ret = regmap_update_bits(port->regmap,
 				 port->base + TYPEC_CFG_2_REG,
-				 EN_TRY_SOURCE_MODE, try_src);
+				 EN_TRY_SOURCE_MODE, 0);
 	if (ret)
 		goto out;
 
 	ret = regmap_update_bits(port->regmap,
 				 port->base + TYPEC_CFG_3_REG,
-				 EN_TRYSINK_MODE, try_snk);
+				 EN_TRYSINK_MODE, 0);
 	if (ret)
 		goto out;
 
-- 
2.53.0

