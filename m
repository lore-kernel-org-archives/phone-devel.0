Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796948633;
	b=mKZsX/6LwyqbuBjcWz/6WwaJysdtibgHNDKIKK2xTlLMWT8dRLl4PHcz0e0IoarM1Mll
	 vtkESb2OZHdDp0GobkuWVX7tJdJBScB0w66eaLmTpHXPX0dH7yPwkq503Ci2j+ztmYdvv
	 Z6SrlbKcWz8Q3p+wzC3NwwsSy800pYNtY7OTYQd2AS6xmJ/DyojmRcY56sAkssJGqiwYs
	 6UvwFDB28VhQRnbxiJHeG7uks81f/d2Kr1/W9ye53FYdkLXgQ3nKcqK+WmpLAi91iDlYI
	 RgQFnlAFoIbm+eCu7R8lnl3dVRsML15Fvidj5TBUV64gqDCf6D/7Hc2ehs/Vxud3BzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796948633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=70o3zHYf4fE3JGDxbJ9MBLw3mRsMrHJFDBkB9hIMBmU=;
	b=jGB3UMVJoRbg/Kvp3QnxhWhdqxYdY5yeLB7q6t0DJDFUhVwmIVCOzkxEoub8WsloW0zn
	 isStxhwTWAHujc3eCmkSRRL6X2UpXCIYg6QS8eua8OFGl2aHr1mhgFFtdwD7CY9g6bNiz
	 wFzsMuRtRgD0Ye2jBfimrdjL7lKSYBEZBles1/PhzaTOFbohoD2jkR2Z9OJvve67dcFpn
	 vccrHQhzYOnU6PvXRmwzK3u7Ozug3TpFpiO558ymZT5mA+HUhfA7iiawQFKLcJPALY2yU
	 aekXcOgC80lFXPTCvMGnsp+oh64GjKAt83rAaTGffVLTdD+3HRZQYRbHvgjWQoTMyiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tHN1uu/A";
	arc=none smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEFB4606A32D
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 00:23:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEFB4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tHN1uu/A
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3b008db1662so1646441fa.1
        for <phone-devel@vger.kernel.org>; Thu, 10 Dec 2026 16:23:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796948631; x=1797553431; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=70o3zHYf4fE3JGDxbJ9MBLw3mRsMrHJFDBkB9hIMBmU=;
        b=tHN1uu/AVjVtySHvC6LrAVXjQO6/aPQ0zFpg3zjGVPK4tITkpR8jgwfj5GtRdfPRX0
         ulMAVH1Uh2P0zEn25xWlYLC5urDFWmmxYTXIR/qPSo4LWTaYfdDQ6gp2tqMNp0tCK2mr
         cPQw2Yj8UgcjJL8dxN6dcP9YS1ArHK2qSBMoB6tXRA5TyqB5y9MpPEk1Ox0Uu2fn5bz7
         BD6SG7pjn9vuqct/bdpdUxc0iutUkB1H1KfwuhFdvwJVcE27khcFtV/g0fM2c2bGGKHJ
         gSPbJ80a3x239NLvwg0U8yBIUjJlKZ0f+MOPLXxRmbChKO9ePeLhoWa9zupmwoSAatFt
         L10A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796948631; x=1797553431;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=70o3zHYf4fE3JGDxbJ9MBLw3mRsMrHJFDBkB9hIMBmU=;
        b=wkdX9+/8Qt4PmRjp3PPzWmL/M1g9DQfnZaRGGl8WPZ2sGJMf5b8vICsOBO9quk5yck
         7Vl15OhO8Meaj+U+w/fvRXzTR744VgbkdjMaUKLbl3sy9Hw+QkISlDoBclDrTGkLqXlh
         TgBMe0TXo4k1VWAl5SJ8b5hLigJ1XY1BTUcmQrvDJ3mK936AeILbf+KR+/vSjXklRvYh
         LTK3l6b6VF+eJu8nyDaP2Zm0bxsebaEFp7azA0gTIYR1EFhc+a+/oF6xOH9iYYfgY66Z
         LdzJRgXfEUAP0BSYTEtdu8nYpl4FKc49T2uVe4GNTb8ItV5qiXhRGrDa8YDbEu4m8Uww
         6f8g==
X-Forwarded-Encrypted: i=1; AL+hErEXy+d+QBXbMdSmCltgJvOy/mCD4PbFs/VSe6hS2Al7TYC+0fS/+pXMvOinxPHrbHNd/vHMfahrJ3SgKA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEdsCGQ0wqRxA0QPCp987nD+1w6as7HVoFTcu8iCGHHZvo3l043
	cMJXQWcXGzcO74zzo0NFFQw14tJGXRZDbyNJY9bTSzPJYb/pgz+drMib
X-Gm-Gg: AZFdTZeP0vcI5n1lQX/eZBF1SkHxvUGvY3hgHKeJIkKl/XkGQJaDSe4Lp58AAFip6uo
	meMPUoX4lLhj4GsBCOyHbZTgLGWka1uTg7hZEYnrdXHrMMdcyl1/rriP5Q4Mqwb9P1S+ffADq+h
	vLKrCpvgtpDtIH+EyVH5z+scRIupCu4HDG7+pzirmWWUM9ytmGah/0s5OxDieRTlkKaGef2MNUQ
	cN/Jb+Vz6U1ECMecrxdCAdi08QFu3XsuJKqktBW944n06ajClRFCUsEoMB1Riz91seSxW/q/Two
	7QmFCDAm6buC73PAOUtNg6/0TuU78ofQ+l/LftjEwGOl9RIlYWjPELmM/ouR1L3pNhhYPXb9rpK
	hIb/lYLlprJNyPRxXc6BmqzgBJBKjkj6q45AhKdFcmZD+ipsn1dEezAlz0zV7OlcNlVZdDNM3fJ
	C3ko1xOKEg9K/HYT043l/gXXjvbGdjBW68STbk9koex2WjJYDBopTJ1nKY8mh7/hIAdxp49nZ9U
	1eaFYH3M0FtQqEujzDmOJ6LFOsCl4ZbmcmHbq/470swJE3t9T84VyaI5LsKxEiIZY6QDTQisBAu
	+TnMEwCYW32sJUJM9B7npW7JbPg4URMf0Ak8pf/K7oWYcGaUAivkUMJQO4QPZF7pgKfiZrilZDJ
	5vdV3r+XNsOdamgGirIUvlIaj0S7mHQx0hGa9mbvGQ4mpni1grqjXlMklejpwcmeQlMCKWeb+Sm
	gEcLJedseWCAgmvPHa/UptATW1S0m6m6E=
X-Received: by 2002:a05:651c:31ce:b0:3ab:40b1:c4a4 with SMTP id 38308e7fff4ca-3b3031bc872mr97971fa.14.1796948630534;
        Thu, 10 Dec 2026 16:23:50 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b2930e2757sm1852271fa.34.2026.12.10.16.23.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 16:23:49 -0800 (PST)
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
Subject: Re: [PATCH RFC 00/12] Qualcomm Type-C support for 1st generation
Date: Fri, 11 Dec 2026 02:23:34 +0200
Message-ID: <20261211002334.666238-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260926-typec-v1-0-31adc19f32c6@ixit.cz>
References: <20260926-typec-v1-0-31adc19f32c6@ixit.cz>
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

On Sat, Sep 26, 2026 at 02:40:19PM +0200, David Heidelberg via B4 Relay wrote:
> This series adds basic USB Type-C support for 1st gen devices, covering
> configurations that do not require VBUS power (e.g. devices using
> externally powered docks).

I tested patches 1-7 on the Xiaomi Mi 9 SE (SDM712, PM660), on 7.3.7,
with a board DT of my own: sink only, data role device, sink PDOs of
5 V and 9 V at 3 A, and the PD PHY supplied from L7B as on the stock
firmware.

- With a PD charger offering 5-20 V at 3 A and PPS, TCPM requested the
  9 V 3 A PDO and reached SNK_READY within half a second, and the
  Discover Identity AMS completed. Sink PDOs of 9 V 2 A and 9 V 1.2 A
  gave contracts of 2 A and 1.2 A. Repeated plugging and unplugging
  over several hours of charger tests caused no trouble.
- On a PC port without PD, TCPM went through the soft and hard resets
  to SNK_READY at 5 V, and the USB peripheral kept working.
- On this board USBIN_ADAPTER_ALLOW_CFG already reads 5 V to 9 V
  (qcom_smbx doesn't write it), so the 9 V PDO needed no charger change.

Tested-by: Andrey Derkach <gabin278@gmail.com> # Xiaomi Mi 9 SE (PM660), patches 1-7

Two things I saw that may help with the qcom_smbx overlap discussed in
this thread:

The qcom_smbx init sequence clears the power role command bits of
TYPE_C_INTRPT_ENB_SOFTWARE_CTRL (0x1368), which the gen1 backend sets.
The built-in charger normally probes long before the port, but in my
setup it takes the port's power supply as its supplier (for the PD
contract's current), so it probed right after the port registered. Its
init then undid TCPM's CC open during the port reset: CC came back
100 ms into PORT_RESET_WAIT_OFF. TCPM recovered when it started
toggling, but it's one more reason to move that write to the Type-C
driver, as you suggested.

TCPM's port reset at registration opens CC (TYPEC_DISABLE_CMD) for about
a second, and the PM660 starts its BC1.2 detection (APSD) over on
re-attach: TYPE_C_CFG reads 0xc8 here, so APSD_START_ON_CC and
WAIT_FOR_APSD are set, though not by qcom_smbx. On a PC port a
detection then takes about 1.4 s. qcom_smbx reruns APSD every 1.3 s
while it isn't done, so when its status work runs in that window, as it
did when the charger probed right after the port, the detection never
finishes: usb_type returns -EAGAIN and the input current limit stays at
500 mA. That one is for qcom_smbx rather than this series.

Thanks,
Andrey
