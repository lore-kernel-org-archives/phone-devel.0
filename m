Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269251;
	b=X6704FD6kGli9W4KSu9UILmXSGSnSfSHi19KGCGI3S7MM3CQCjuEdWRr9KUY0Bx+QVlB
	 wCiRsaV2OvpJY9t2FObkMEF3UkX6Y4yr9M6Fnk5M+0nofDMwR1rHtZ6fPUSADAwJbi7sK
	 BfIZQNjaurNinjoXzaD5A1iCTvnQ1Wo8Tr0UORJeF0HTudg04wkg/quAkNRVi0drpK+65
	 kxlKHEEkGm17LvkAhkbIvgapnLTHzg8Aacgh5fFfvgSOmLX24IXC1OJNR//BIflNv1ijl
	 W8KSli8DpL5FL3b7nWTDYjm6rTpd00H4Yd2e+g7b1tak6KTXu7xUufrOLAQgGh8MS2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yYNOzdaJ4buZIUvFPNO3btk6k6TSlRhHK0xjlj/jmTY=;
	b=SZzzaDsAAExokMb3MCfMWyl6QwYLHBHI5kl0k6T0HD1Id+wwIEoX/AHVaruobYwTXGHa
	 3Aopdoh/NWIwgCBM6gW81+QpFx4vtvICQMq+cS8DxMLybFOLpUnH+dWciyJdEjVLXpDIl
	 7VeMUB2FvlSuLuJug2nSGRD9UCpkSWMVjuAgpyYIRwCiSYtGLO5u6gAUNsbeccKgZ+VPA
	 2sqaSc8ia3yinhsc626pbzlqORN+JQ2bA19hZ7oULFFF6aLQOaJqH+pE4f3HGB+B2+VoQ
	 tV+81b4XqKvzb+XBPsk0Pv7bMsvlSTmaDJ8C6nOLG8G0SoaYZBAzmQ+wXalBMesan1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z7jbvD2x;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE7B2606A33E
	for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 17:27:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE7B2606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z7jbvD2x
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c527383d51eso55076466b.0
        for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 09:27:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269249; x=1797874049; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yYNOzdaJ4buZIUvFPNO3btk6k6TSlRhHK0xjlj/jmTY=;
        b=z7jbvD2x8vPgmeh5oeQ3fRAFGfFNtVBJIRwqexPmy2EVlMacG+p5Xxa5UCeGgHks7j
         +qrRVkhEsJoBC+KrBOqbAf7rb2aZRKZ8TbzC2kINCxXc7acL6EIxff+TxcDwEuGfU+9r
         34CSUCkD4ISd/RRa5I8plLZyGhsz8Wt9LoWEZkB7Zm/8lub1sAl+JyF0AEAhu85CQUll
         WOo/TdCuF9qy51Cf+ZtXcRMyd4yjMlu2nRxGsmzBq5g3PLsuAL5KOC2H8hGHrRXnOf4O
         QUDwDc1MeBZGOexHtxCRA70n/dU+sqouj+K/4imGYYGQuOo4bgwdsGozW5jPZGOU2kNW
         uDIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269249; x=1797874049;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yYNOzdaJ4buZIUvFPNO3btk6k6TSlRhHK0xjlj/jmTY=;
        b=j4Foaokq1nb2niaCr6iTzbKri6wABOwEyVPllXwpqkVzNnatRGxsTKIk6Gw8z/S6dJ
         cGuSKst6WICM5yCieTPjM3BGL7yfwitV04132c1Bo/0uAeoD5LajeBcQbU5ieKXFgX1z
         tSrHniSxHba6mU2TtZFKpZZP46ECU4wf0Y2rAw3Ac21r9Dn7W8U4wumv41SVdEmWUy8h
         wyrLkJECQcUwssh+EmWtuHPvyhp7ZDhsBKotOw5N8lnPkC9tiQzLCeQEplIGm6VBzofh
         qlRgcAr4d52HqS4C/ABFmUFJ3ALbcUk9u51xXDdp3RQnGogeYC0CujjCSTgTbkRfaGTd
         UyoQ==
X-Forwarded-Encrypted: i=1; AL+hErH/JXNVIeQKll0WLB+eyO0zfqu61QBaOj/kxncWlq+ac54dlhimoAL19JyYwCb7YYLiEHvEREfCxK9TKg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHlRuLEtNiK/g3d3xLO/RTFhsqob1W5JnT5nNSUrGy4xkK587vw
	tuw0YSsxXHPUWVByYnY/muHJwt0vIn6B6s9ovHZeOAufgdHOGdUhN9nR
X-Gm-Gg: AZFdTZcMVMe7J41G9aPKa4xpc5lM5aUmF9h6M3rRn66gFqHjCkVNOlhdifgZny/Q8iR
	U4nBKaNrjH0ISq8dXuHhYsBiQKL6ihqzluqqMXWjne6GH8yNzEU5jIGVzmBPkSduK9v0YKXQ7iY
	6S7PQDOfH23G0w5M+Aie7ybGRoyRF5VvZKPMkJO8dPTYu4GgAsp0BBXlws2yF3xgZGnfnAvPIRE
	be6td+Veetd/+elYG6oOTyV9qbFV6k74M0mLP5r+tARnObHDZvMXz1WrnpI9R4RP5wjchAdAheL
	ZyPa4d5hQoDzWdYECyqTWFwcnsvHqzs7xgQjXSw6sSBgsmBnZVCvDnhyDzhCVkJABda+AhCWu0U
	QOEa81F0g3SkvQQrTZcEv+uiv9Grhag5dXW4M4j51J/67nd96gUyZywuMqCx88hkp5dcYwRQMWr
	PGY/Xwiv0bSp9+vWS7px5dTUEOY3d5XHu22nb0eP4jsX+18gy0/AY9o17BaaWLYjEw/yZ7T1wXk
	0JKGKCJdZLe1lQunYow9PL7aUl3jHMHY/RL4sh1I1zsNMKLa3vUPdH7Iu0Iutyy/kXcoQrzAXLw
	8EclsN7Sd1Y0P//yfHAfhNPB86P6cBOc1agnx0sFEzFXf1NGcCrHSCUCydydi3m8lZNM2XAr2Zg
	xaZbrVV4obsVnc3rrpzPiHWxklnr9MFmbzoYhYrHvevPHpBbqcw==
X-Received: by 2002:a17:906:6451:b0:c52:7255:54b5 with SMTP id a640c23a62f3a-c5639bd2e20mr64358166b.9.1797269249061;
        Mon, 14 Dec 2026 09:27:29 -0800 (PST)
Received: from workstation.home (44-134-210-87.ftth.glasoperator.nl. [87.210.134.44])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017f96d8sm206798766b.66.2026.12.14.09.27.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:27:28 -0800 (PST)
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
Subject: [PATCH 2/4] arm64: dts: qcom: sm7325-xiaomi-taoyao: Add PM8350C flash LEDs
Date: Mon, 14 Dec 2026 18:27:21 +0100
Message-ID: <20261214172723.674944-3-zstaseg@gmail.com>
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

The PM8350C flash LED controller drives the rear flash LED, connected to
channels 1 and 4, and the front flash LED, connected to channels 2 and
3. Enable the controller and describe both LEDs.

Signed-off-by: Stanislav Zaikin <zstaseg@gmail.com>
---
 .../boot/dts/qcom/sm7325-xiaomi-taoyao.dts    | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts b/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts
index b47d3cfcb0f1..c99d90c38625 100644
--- a/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts
+++ b/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts
@@ -759,6 +759,30 @@ key_vol_up: key-vol-up-n-state {
 	};
 };
 
+&pm8350c_flash {
+	status = "okay";
+
+	led-0 {
+		function = LED_FUNCTION_FLASH;
+		color = <LED_COLOR_ID_WHITE>;
+		led-sources = <1>, <4>;
+		led-max-microamp = <1000000>;
+		flash-max-microamp = <1425000>;
+		flash-max-timeout-us = <1280000>;
+		function-enumerator = <0>;
+	};
+
+	led-1 {
+		function = LED_FUNCTION_FLASH;
+		color = <LED_COLOR_ID_WHITE>;
+		led-sources = <2>, <3>;
+		led-max-microamp = <600000>;
+		flash-max-microamp = <600000>;
+		flash-max-timeout-us = <1280000>;
+		function-enumerator = <1>;
+	};
+};
+
 &pmk8350_adc_tm {
 	status = "okay";
 
-- 
2.55.0

