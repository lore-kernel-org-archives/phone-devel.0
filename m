Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797673831;
	b=wnkamgMFy8VvSk3yGqZuHV0oRUQVYyS7bsPPXhC15D/a43UoCzEQl/hoLrLmRSe9UhOg
	 srAY5uAFeclRTTJN6ImYghMlc9sff0TxXNYMz+/6RedBVPSXxk5ankPhEiLL8iDpPR2xK
	 cNgSOODHXSWKXAlVw0u5hXephZeqdDYRIJ04GWZbTKFFm6AftzW6rHvq+rWs0c0gXTiRT
	 eG58IFaIDctb2Ul21QYyqBo0bXgNQsRpyvIhAlhrV56hmRuPfqpzKE3R2Crr4vSpcnrx5
	 qSuerQ+WGEzkIAxAzhqu4XkkKabXw4CFVyjtrPzGCX9D1w4QurP2YcM9fFrK95/iaDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797673831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6JSkn+aOVcYXQZ+SR8bZ+egWOBMV+W3Ugt7o8+RfS0c=;
	b=yc/gZS2+n/c9+KbIEcd15ETNGReEZZaaB5BwMN5rSjFTSDW2/BUiR3T2n6/cwB4vwXgX
	 Xef8k8JTO2hpZAoZNu3R4XtmWNsDEI1Ru18Wr7cqQvJNW8oOHZfBVIwpadJqZfJZ7rs9Y
	 FnQoqC6TTU7ZTsMaN1cPHQYOaKpsqYhB10lddR6YzDytUXS6aRSNFtjqrLDKwjpNIsqeN
	 Hvjk8Ph+l+2fAND3y+TZCpUqXBGNuHvmNtep1oYx+SJ1QqRQJPzSdp3dTHp48TrPMt0a9
	 U0EyVYk4Kp2PNWiaFtmof7ut8ZV5wq2/ngzA9e4b8km3HqBpaFQcY1vszxEr5qJePFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KstvsiSf;
	arc=none smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25C6C606A336
	for <phone-devel@vger.kernel.org>; Sat, 19 Dec 2026 09:50:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25C6C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KstvsiSf
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c3a86bdcc4so1922157e87.0
        for <phone-devel@vger.kernel.org>; Sat, 19 Dec 2026 01:50:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797673829; x=1798278629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6JSkn+aOVcYXQZ+SR8bZ+egWOBMV+W3Ugt7o8+RfS0c=;
        b=KstvsiSfnQD4SnKzH9g9qO3l1LhrG9cts6rQmwmQ4HxJhiTTwHWXVRAotQkwrW7oR4
         qTqqBC2t4+dTA4ZOyXa9sF1NTrB/Dl3ksjQhWbwYab+vdqsYQ5nMbLu2gecxfH9Lr0Tg
         j8hxZTxOmcB44Q1EHf3pUU21tIl/bLtf6F1TaYo6Yv/kACk6Es6/IFt9tI3owV3nTwov
         StOGXNDF3OJeExFIHptWdEuwMLQzSW4ivBbrdRKJYNNb+WzSeXXQq1B9UL0npvchDgwa
         sLth65CV9la5At0gZ/EyO4myskH6ZIBnJT9dq688iTsYIY3+1gqGQzoTdEhR+GgozYZF
         U5eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797673829; x=1798278629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6JSkn+aOVcYXQZ+SR8bZ+egWOBMV+W3Ugt7o8+RfS0c=;
        b=nhsGNsrzwm04sfqOKt6ro4kW0qe0nNoHZOQnnKNnPwsqsSO4HPIxjC33fcl2EXH/0O
         wLQw5D/LDHEktEr6Y8hiMY2Jzny/S3HhedzLmJa8VdCb8/skcH2ZHYUQn1dWZjOWEN/J
         7GXx0p/t8jiF4b/p3wMR47hDaWIR+ZkyUlm42Z0+BJVh6fs8VyL7ph4V+905ogXGuXX/
         Fu2JAQ6T+KFEmCL8azn1U/KcJA7R7LIxG3lvheuEoMQCt9IZINQLBzqSNyCG+kxhcjzU
         NDJieZ+Vg93nj1FeaRnUpBA+be6WL59B8/3Q+oQUSC19PX9MivMfCghXFmf1Lzp/oEGz
         TYXQ==
X-Forwarded-Encrypted: i=1; AL+hErFWYWiowLG2IM6L4L0HZ7YJ6vnIFIRzf0y180g60GsRvsvIiaiRBzpTSJiXMRiEVtG0oi0u0TLP3S2mfw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGFJ0ER+Ip0ftMzMA3vfPAtE9t1TCmOfUsmtKYXq+Ohrl62JFzE
	2pj7uzfw6u3RFdwFMCYTMHw8xv2ZD8HUc6x1V0NSMKi0xiMqbToTxib3
X-Gm-Gg: AZFdTZdORm+yBTssqWU6DX5WZkjw25tgS4VO4j5CRhsWotl261yXiyMSnd151PjXMZu
	/ZmzMmTcq17eh0njitKJEkfcbJuvs/NtmawEkGxhqTtgcKFKb8eJk2XF3OSrHGXDB3ga41TOf2G
	rK0hL6zivv1nj2r2tUGbch0UVAutROx1GGmZpNFNZnbHkkcWJC646UR3tsOwB+jXiJcDTLzSBDX
	924F1Rqyx7DvaMsbniY40P1C9L/EUo25Jzp5EOf9zUW45ypDqOccDxqD2X/Cs9QsQvC3VSyadC1
	hhpeeAXTVJol54l07kK69r81O6M0CYh5HiUlBWC62+Zaxcykr8UObTlbrTKs7uzoWxBUcGSPjP2
	sDm8UrGLNQK0PPq7b6kOYiu/wAwZspDEH5ST8jcrNPxxYURuxbzYDHeVfC/UaPfhTcpI4XwXqMU
	ZcnaWBg7CVjYvA1OtmyB2r0jAfe+3uy4wQYObkLxvGQLOOAUR04H+P1q4Yzf41m/8BKnablSIF7
	7jaJ8474TOoDFvohueP9nRNDkF5sWqDyfIK062RXqvqBBLXvw2FO7CfabSkgbyi5aQEl+Hby9q2
	1/1AdwbP4CwJhc/AjSEg72YL1RkTD1pIAu9kRMq5OCCeGF5jjhB1XWvMMslMpitqrC2xpwD1lOd
	sX2xwbMwZM5sWltYCj8n7Uz9i0fd84UwLjYcnTcNlKcCGR87J05wvbNJ8/bUr/BPWYqTQNVX9iv
	+rdk1x2/KOy1t9k5GJtKkytjioCo0YhwWCKmJeEybb9PNd6o+TYuUm
X-Received: by 2002:a05:6512:3b11:b0:5c5:84d1:4b3f with SMTP id 2adb3069b0e04-5c584d14d75mr93736e87.37.1797673829011;
        Sat, 19 Dec 2026 01:50:29 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4bb3c43dsm3766551fa.34.2026.12.19.01.50.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:50:28 -0800 (PST)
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
Subject: Re: [PATCH RFC 06/12] usb: typec: qcom: Add gen1 Type-C port support
Date: Sat, 19 Dec 2026 11:50:17 +0200
Message-ID: <20261219095017.2252365-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260926-typec-v1-6-31adc19f32c6@ixit.cz>
References: <20260926-typec-v1-0-31adc19f32c6@ixit.cz> <20260926-typec-v1-6-31adc19f32c6@ixit.cz>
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

On Sat, Sep 26, 2026 at 02:40PM +0200, David Heidelberg via B4 Relay wrote:
> +	/* Disable first so the state machine restarts toggling. */
> +	ret = gen1_typec_set_power_role(port, TYPEC_DISABLE_CMD);
> +	if (ret)
> +		goto out;
> +
> +	ret = gen1_typec_set_power_role(port, role);

On the Mi 9 SE (PM660) this restart raises no interrupt when a partner
stays attached across it, and TCPM can then wait in TOGGLING for good.

I hit it when reloading qcom_pmic_tcpm with a USB cable plugged in, on
both reloads. qcom_smbx takes the port as its supplier, so it probes
again right after the port registers, and its init rewrites the power
role bits (the overlap from my earlier mail). CC comes back 100 ms into
PORT_RESET_WAIT_OFF, where TCPM ignores it, and nothing follows the
start of toggling:

  CC1: 0 -> 0, CC2: 0 -> 3 [state PORT_RESET_WAIT_OFF, polarity 0, connected]
  state change PORT_RESET_WAIT_OFF -> SNK_UNATTACHED [delayed 920 ms]
  Start toggling
  state change SNK_UNATTACHED -> TOGGLING [rev1 NONE_AMS]

There is no partner until the cable is replugged. It can happen at boot
too: in one boot with the cable plugged in there was still no partner
45 s in. In the boot I described before, CC came back the same way but
TCPM recovered, so it depends on timing.

Reading TYPEC_STATUS_4 after the role write and calling tcpm_cc_change()
when CC_ATTACHED is set fixes it here: TCPM reads CC right after "Start
toggling", attaches and reaches SNK_READY with a partner registered.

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
 
