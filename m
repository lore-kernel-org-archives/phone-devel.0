Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269251;
	b=Wg29eoTbV70XUEJwuvVivo52OsWhT6MB2Rz5nngaILR7UqVUFAzqF/Ch7NUU2lr08QGu
	 K9vufAb/84V91Y/WpuFxFQEttWz1vjhrxsyWlUeLpwMY4T+nKkVNu050UNI398qmE5vVa
	 uQNpKDHG/poqNDbZ25iSXOtkBAXLngceow0rv7tJep1WB4RCK8fXpJb8ak11ZwKUs6rYP
	 uLHHIYYHooSa5h/zJv7/Wf6vzbXPw9w4cjqRR4bOKPSfS+/Y8HlTv7Kfq1RlR1dQprpLd
	 jqbDx3soFlHgfoD1myLUDDoraKnRcfBKKK75QrhjE0jUfDvUFbBB5qcvDIEkmBVeV8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RFQMpccNFnG06eZPwJKQpgaOj4dGGDlgIRJlj7IyL24=;
	b=qofRwE+OksM1sF+Kkd8ker6v/QShPgnPYa4zT3TCVw2a26V2VtO3esarPrp4VWmdn21a
	 zI0IDl1HJI+ajS1gllqkdZUZ9zWadhxNdZa7bs8gol/QtFbG8+uGjTUDoGo0X6YVzgcQa
	 FU1blzC1lWTeKjiHUjb04qwtV17k29/mzDWawSp0ppTIg0Ej/k+afCVWAlVlkhcjn29VU
	 a+aDL72oktBfDES+2rlR+9+gC8LBzl/rTbpFeHYW61ev4HpKOxzEmVD0VZtQlwh1e4Fqp
	 XsR+55k0nk64q3vDeNtKSo/QJJTrmGJL1Gbo/PCg4T6aLmFCasJsU8SEsDcj15gWlpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X9pB0U1j;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ECDC606A33F
	for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 17:27:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ECDC606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X9pB0U1j
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so4010243a12.0
        for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 09:27:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269250; x=1797874050; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RFQMpccNFnG06eZPwJKQpgaOj4dGGDlgIRJlj7IyL24=;
        b=X9pB0U1j3BJLpPFR5Am21M7D01b6KUq6ajxTh+4qPCQt0D3Fer7KefnZtApFfLWyru
         K5X4JTf83+R1OocqYyR0eT0UokHhedG+ruee5ZkoogI2OgibiXpXWseEGdtoGUzt3QfM
         utbHhAWECyRNHepf7+twtuAL1eVRsyrIJR7L+oDIstkrjmKkJkEXLDGcVAy7IiggKvUG
         xz3QoWXGSgO6a8NFDxeY5+t9PJJqi4OnBQIyrSEUSAj8HMqSBXuRSMUb9hoLkOuk077P
         plq6awkjHinY4J1YW0KVbR8v4z5OjegKDP3hnv6Ti81G6vEiM6f+/ZEeIDsDbi6XYgye
         t3kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269250; x=1797874050;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RFQMpccNFnG06eZPwJKQpgaOj4dGGDlgIRJlj7IyL24=;
        b=g/fROlu2tkmub5TnsreLeBGaXv+fg/b24KXmfSTZrZysFuvFPnjYnX88U6W+MITSKd
         Iw2E7JGZLNbf4Q0l3RUFAhILBNIT7wHK9xzNpsyJMQeFMFxYee+If9QMNxHzHlkhE7H2
         Ye1TCJ6HEFyZM+whzdO25Xy/2R2aYtgJrnK6FnSKjJ99P5YcEcl47l8AqB15mY/BfwMp
         3kNO3WgXU3BvaAYFiRVQzwEON4KuGmB0/K5g9fZXNa+gtfO8nDdGX/iotTUs1fAWzoR7
         +z8fc0elgJeO0wa2RnR9ZbkHsgWRXVtN/PF6hR/SDZJePfY578CSUBnKN+bDPmw4PC/f
         idRA==
X-Forwarded-Encrypted: i=1; AL+hErF7zh9AcH+smjk7Tg58vZM96s3QNy8ai7ZFlt7Onrz0U5jK1QXeTl5ENMMv3l+eYCYZfHO14KLjDrXJmg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEHqQahYYiuyZrkEo6ixdQJ/CZwAodX5W5qEOYzmRoorAab9foj
	uuZ+ZZZR8HHwP6DVLg/SVh8XWe7cgqd7qqaM6E/7vIug4mXn/E7VHDcr
X-Gm-Gg: AZFdTZd7RzwF9A9wRKNHM4JKGIejo4lRC18x1yEZRkrdTAUQKpLR5PcOMoUsomFUr4J
	Fd52/8M/4EAjxLZ9prbzfF4ixvYIOGHQL9BwqsZDTy6tU7rpRDeBX2QsWP+fPyi8K6zIrglo4Jk
	+s3cLkf/55v28ECygpMi7+HWfQHrwIUGO/IB6pUGbwYEeGtJ2uRODew+KhOR0ipPx8nE8f3z7kW
	wu6PiLhN5IvA0CClor74uMSK+RD79aj6Q5lQCIEfgOei5AgxF/QTJ8lndsRTAdRzo8Ijt0C6B18
	YkhwJPXKE0FM06M3OzQYU4500pYoiijW1sPNNPBSL0z0zgbuu8aMvBOT8OJ0/koxgQg8pIcPhfZ
	S2RueGzbNUrfFtVUQ4ubZySPekNGAlF6NJNNJkYPgAXpZt/DKEu2K+sbkUIT6pYfa6vp/BZ6w71
	AiWDZZqTT4eMoT20iSiqWSWGD9a3xxYCszge/m32GO5BvnC2xHORVrYL4yA76v6kWZOoAMeIkhZ
	vmhBdO0k6e/c4O8n9MpUEAdfE9ug6sNI3t67uWn+1falq+ppkKpM2wF5vFqbLDmhItBAFZEbC3d
	3Hn0cl7jTyF60b1a88bEwpTcUy22VAy1Vx9+jwgZitncu1o+AWd36+lSQXyPca4Fd4yYIH+Z9eh
	tjbY8WVACi3MUTVzP7YlueBTDTWlYQrMlBSafB41TM6mGO2EFSEw=
X-Received: by 2002:a17:906:d54a:b0:c4d:2f6b:435 with SMTP id a640c23a62f3a-c55f3ac2279mr438258566b.18.1797269249882;
        Mon, 14 Dec 2026 09:27:29 -0800 (PST)
Received: from workstation.home (44-134-210-87.ftth.glasoperator.nl. [87.210.134.44])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017f96d8sm206798766b.66.2026.12.14.09.27.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:27:29 -0800 (PST)
From: Stanislav Zaikin <zstaseg@gmail.com>
To: devicetree@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	phone-devel@vger.kernel.org,
	Stanislav Zaikin <zstaseg@gmail.com>
Subject: [PATCH 3/4] arm64: dts: qcom: sm7325-xiaomi-taoyao: Add IR transmitter
Date: Mon, 14 Dec 2026 18:27:22 +0100
Message-ID: <20261214172723.674944-4-zstaseg@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214172723.674944-1-zstaseg@gmail.com>
References: <20261214172723.674944-1-zstaseg@gmail.com>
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

The IR transmitting LED is connected to the SPI15 controller.

Signed-off-by: Stanislav Zaikin <zstaseg@gmail.com>
---
 arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts b/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts
index c99d90c38625..62282e4f28ff 100644
--- a/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts
+++ b/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts
@@ -976,6 +976,17 @@ touchscreen@0 {
 	};
 };
 
+&spi15 {
+	status = "okay";
+
+	irled@0 {
+		compatible = "ir-spi-led";
+		reg = <0>;
+
+		spi-max-frequency = <19200000>;
+	};
+};
+
 &tlmm {
 	/*
 	 * 48-51: presumably NFC SE
-- 
2.55.0

