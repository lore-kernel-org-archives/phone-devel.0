Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704852;
	b=x1eC8IXq/IbpSOuLOr3zBb73rBDo2ezmwy8Y4bibtY7NosGduTT7F70RppVBWPxYe7Rg
	 cRKcZUADk/25K+AnL2/mmtgExA8ST5OYXaZy/w6lJdo9JHwW6gpY46Cr7urcL/rF9BFvu
	 j4r7Ww3pgnVq3VK/ogJYmx+rcPqG/RVJpmXLGOFdNhp2p0bKdVjiM3VRjhTzQV7hrjUQ0
	 XgbULmM0NQz0H13IBIrTk/gtvoBR3JgxMIdgYdIihuTa86WDEu9wLgL8ETpo5HIiRXxI6
	 ykBIs0JonHXPgMhfq2hHKljljWwyqUvI9HdH0+Yf6YGmMHUtowARIKvQvNnskJrNbeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=4eRirMNYoFFidy/m3YWmY40spTukvseoN/fgFM7BEo8=;
	b=p7IhyOAWdSktnpehEhIO44M6U7iF9VjDOgYsiZCYPoQUYlGKCtjDRtgXpBiClTbf+6lb
	 xA5pDdIVPvJjAFvTew7urGVwS3+EChnG9yONYEN7gzS1NAPB9zM4uttKgFDAMgBNyqFuz
	 bwB0oaPVevAe2Ow4CDjJn3syysB7OVqSerIoae9dPx8ZA2kCDYt7XWVqyHqQ03O351YmP
	 Vzs5bSuaMTsOD10KXGYhdjFMRZHkMw8kh0vCFKE2bcYQevuG06ykZSZ+MJpT7nDMBTbnK
	 RukQQgDXv888Ap4Fr12Qo7MjXQsqU8WlzppRK5Ml/Oi2RvDTQUYovlCCISO3cJEhndQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=msyv5iNz;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB28B606A695
	for <phone-devel@vger.kernel.org>; Thu, 31 Dec 2026 08:14:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB28B606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=msyv5iNz
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6c9883dbd62so8806520a12.0
        for <phone-devel@vger.kernel.org>; Thu, 31 Dec 2026 00:14:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1798704849; x=1799309649; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4eRirMNYoFFidy/m3YWmY40spTukvseoN/fgFM7BEo8=;
        b=msyv5iNzL/PAKiAIZmQGSaCpnBVaASHqAAZAsfrZPRGetpaHZDdDK8uVYQMb9pDNhl
         dRpL2tB9+nkYmT9HfuTeZ0UIffvVXTfOL7GHORQ1RXs0BIeeKCwDtYh6Uso7NLzlR3Sp
         rSL30RD5XAZvrAXxCkiIFCYvo2OVvuGKRd65vA9fZIBB69mdvWzqTv4cH1lpEEl60/0t
         5seFUN0NJnUgj27vB/HsyRLzjAp5tEiAxZQA5YAVdxiDMg5jn+Z/2odZ9uCS+WBvRcSW
         b9hVFQybBy2aCEAfDBT/ujnbRqS+u/hKiKxZgcbbZpYEIUb6HDOmInTBPH/yXMLBzs5r
         AoyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704849; x=1799309649;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4eRirMNYoFFidy/m3YWmY40spTukvseoN/fgFM7BEo8=;
        b=mUmKouW8YPK2714aX4aQK+/Z4hRCGbK8IA6BiH32WWdhfrEVPEJLvHVtCraS6A2jNO
         Q23hJAIjpvAz6+FgWL0U7vAV2o1bI6b8yU5gcQ7dwIq7IXPtMALCnQ1AvEsg2248V+Ce
         9L6xENLDLrhalJB49TXq3asiYIMAt4FWwAIiWwm1bxmSMC+chOIChstJZohPKNcCccxV
         HA4K4dU9gBaNpGqBDZPEF8sWx/3Z47ua8Rc8LdH/MfN2JtrkzhGnPSzcTS9MdtgBbR/K
         eR4yLRlQfBxJDrMz0TE0MsdlDJ6kHMuwzpQ64GXwmngx886UCfqTulx4oPuhie+xXOdM
         99Rg==
X-Forwarded-Encrypted: i=1; AL+hErFPUdyKaM2204+LHWJYy/9NmBCTVeRQ4tRvXITup3QtG4D+ZYyxw52uFrJD81r/5JGDJlv2BTM2vuUmKQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGvjQRLH2WvtoG5zaucPR7FFT8AVRQIUbWWHM2TK47DMhKSYDAw
	aUXzlm+Akqw5WBurPKBQHP8+EGMbNsaCP3F43VHgQRwXJ9EesPV9rYJupWogwnoL2e0=
X-Gm-Gg: AZFdTZdHRnraoWkHAlkYlFm8dj4DsCSByA8OjksxFHrOuefQrOcIwfRhT1CZkRkWFNo
	DPuTVNgGqWMxHljxM/wuz+YqwdeZaY0tZPV20zXpPVoxioXs5SJQVjFwioIZtPUBFcxqF9otzYw
	gfXyrtwrpOGH/+JwWP0SlrWw5r7zu61dI1T83BnFpfjgKD/2SQ6ngiZKxexQoQSDH82E7uIGJ3n
	n5U59r7od6WGkTmbdvxdQ/FiV4SaXjAYSYhQjdvABl3+3dGsfsLdZ3CHjxmuHoLm8AaSQ+mmW+M
	Vb4AJf3SiLEqOg1UcE23qu0e4s/RQvAzm+lZwuHfR4J0aO/ZHzRkuFd9mhF7IGOWBZAtZ663d7J
	9cuE6ibkHsaQVUAs1+FOVKoAa6yLHPQUu8AVp3GYQ552DjMqtdv4/uXXZvqdo3O6+WGA8SsuqeI
	2lfOncrxrdCBysg15NfSHRbDO3GmsqvAfzdwkGr0V7CyHeS+LcIF8CsxImBnHjK55Ua4uK66fvf
	2gVrSfaajtHB4Xr9sRr5KYdZaAqskU5uWvzUdrX4/ORNgZRvIT2X05wq7atZrPlw9OUL40GBRuu
	KZcuUtPPT7V+XEjZhTqhrENQbAu4PldGoTVfO/V1nPoywoI0Susa993g06qGUEoZx5EGO9t81qM
	dsZoe1haL/YscCXQTj3E/3zIk4D9kOwhkWE3X9EUzAfcOEOzFAoQ+y6TIj/7vzDfvdk6KDSM=
X-Received: by 2002:a05:6402:4596:b0:6d1:f290:a8f6 with SMTP id 4fb4d7f45d1cf-6d2ff8cab69mr14485428a12.20.1798704849365;
        Thu, 31 Dec 2026 00:14:09 -0800 (PST)
Received: from [192.168.178.182] (2001-1c00-e691-6100-6de1-3f75-7d2d-c7a9.cable.dynamic.v6.ziggo.nl. [2001:1c00:e691:6100:6de1:3f75:7d2d:c7a9])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm7944469a12.22.2026.12.31.00.14.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:14:08 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Thu, 31 Dec 2026 09:14:00 +0100
Subject: [PATCH v3 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-px8618-v3-2-6d62359c07c0@fairphone.com>
References: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
In-Reply-To: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798704844; l=1106;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=TX7immCEvbwRovhLq8JdGFH9KVesF8Uz0Uq3jT5mXe4=;
 b=rQQmzgE1m6OaNwp02AUAddAmOebKZ55kL/CmsQAtUTh/yGVnL7YE9IrBd9lE9epfi4Fzt0r4o
 FrdoukQuoSKAb6eGvfrJy742cPGVJDuRkjD0gC15a+4VBe99GS5iGNw
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add a node for the DIV_CLK1 block found on the PMK8350. This clock
output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
function 2).

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/boot/dts/qcom/pmk8350.dtsi | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
index 565752af2204..2baaaf05e016 100644
--- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
+++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
@@ -68,6 +68,18 @@ pmk8350_adc_tm: adc-tm@3400 {
 			status = "disabled";
 		};
 
+		pmk8350_clkdiv1: clock-controller@5e00 {
+			compatible = "qcom,spmi-clkdiv";
+			reg = <0x5e00>;
+			#clock-cells = <1>;
+			/*
+			 * 'clocks' and 'clock-names' need to be set to XO
+			 * (rpmcc/rpmhcc) in the consumer.
+			 */
+			qcom,num-clkdivs = <1>;
+			status = "disabled";
+		};
+
 		pmk8350_rtc: rtc@6100 {
 			compatible = "qcom,pmk8350-rtc";
 			reg = <0x6100>, <0x6200>;

-- 
2.98.0

