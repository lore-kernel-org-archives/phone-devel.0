Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798360490;
	b=SunDfr0ohLNAw778R3FdD+NfUC4uVVt3fEcu/NvCWcVsHISt4jRQ1JxFScbaxf3Ua8wQ
	 aqToEshv3LVO2Z6WFFF/RJuxRHSbEO8BQmzFQPJnWvtHyA7ukL8uF0IFx5i3CJwVB1jY7
	 ODpA3oecCbMdxU0GO27EFaSv7rXamlNQutJZRIXjDn2ooYxoOXz5dIE4QhxKz/24LoCGg
	 /hr/h43131aZrX86r3sUYO+RVhaNbZKOK6IDf8mALmQUUhAGVfmorEkgD7V0a6Ym2blGp
	 vQIGrc09LEUWsiJtuuHKWZ3vbsJXiuvv1yqc2AlnG+4k4B1yVFftjtzY1YTq/uGviDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798360490;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=DjMsgqfLaqP/uNUnytA87ZEXizyle+oZ6UdjJ2lXwOw=;
	b=rGxpfqeHbWWLK8Vc/TItjagh3skWpdwvMRLf3pwxckr+KSUKjCR+mTi7mBXBArcLBIoY
	 eWSH9m1O17DvouyyClkqOcln4RdQDBwSup5v0bj4/9DOzu09bckOEmQ4/dz2LXE5Be2y4
	 /7+JyENXATu4ktiUZuS7KCxaFc68Q5jnGQ+CmzSevsGr9ZTL94F9PSi5TplBXDA7deT0K
	 N7jJnAnJfuaEndrH61+m9ulGM6MrMaV33iEpRgW0uYlGEha58kH2xpajwFsO/JunS7WZy
	 0V52BSNY7QwNOOEzCvy1r4pA96B2VhPWKapbXA+7cHy01jHDq9rH3dWgp2pRucdnqHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b="i/M5xVus";
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b="JJ/zBnJq";
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F8D6606A31A;
	Sun, 27 Dec 2026 08:34:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F8D6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=i/M5xVus;
	dkim=pass (2048-bit key, unprotected) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=JJ/zBnJq
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1798360475; bh=DjMsgqfLaqP/uNUnytA87ZE
	Xizyle+oZ6UdjJ2lXwOw=; b=i/M5xVusKRSjZAkgywS79ycGKAnrIdubWV+vpB/eRfAdLeZNhz
	DsYSXw9bMu84da1IooEh6kPE0xVaOmLBSPCg==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1798360475; bh=DjMsgqfLaqP/uNUnytA87ZE
	Xizyle+oZ6UdjJ2lXwOw=; b=JJ/zBnJqj5/rh+h38472eIs0hCegJtAmkaSRdwDVA0nTwCBESX
	fm5OI3o4BNvRFiuodLC1qBIl0K35hiA135zB1LV+ZuZs4uJkYIVdrUY/6VVy7YN3v1rQSQd9yj2
	LGVHT619dCMzHDB4AR6Hn2j6udn7ZO2lT2oHk7538CsVCog8hhT9+1QF3XPSSxHoOeCDzRDaDCd
	fcFnPx6GtUoro/uFHVM26Yxhdxak9f6DazYrPJd+KL9U88s8wXzCrgM0UqNQBZlnE1GwOxOx8QO
	k3VYY2NTUX+Pb8Ua/JB07pEKyJhSZZqTzK+EI6SSbPU0cpQi7oCsRyckvtvpwR1FmCw==;
Message-Instance: m=1; h=sha256:q+dO6QAk+txUPjiv839UMsjyOC+jJVl8KwZPmAvA
	x/Q=:hXmfUzF95V84XHAn01/R61tQdnYCwKfsGo4+h6rAlbA=;
DKIM2-Signature: i=1; m=1; t=1798360475; d=mainlining.org; mf=PGJhcm5hYmFz
	LmN6ZW1hbkBtYWlubGluaW5nLm9yZz4=; rt=PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,PGFuZGVy
	c3NvbkBrZXJuZWwub3JnPg==,PGNvbm9yK2R0QGtlcm5lbC5vcmc+,PGtvbnJhZHliY2lvQGtl
	cm5lbC5vcmc+,PGtyemsrZHRAa2VybmVsLm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PH5wb3N0
	bWFya2V0b3MvdXBzdHJlYW1pbmdAbGlzdHMuc3IuaHQ+,PGJhcm5hYmFzLmN6ZW1hbkBtYWlu
	bGluaW5nLm9yZz4=,PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==,PGxpbnV4LWFybS1t
	c21Admdlci5rZXJuZWwub3JnPg==,PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+,PHBo
	b25lLWRldmVsQHZnZXIua2VybmVsLm9yZz4=; s=v2-ed25519-20261206:ed25519-sha256:
	ByCNjQfIn8t03I0KpcmjoTShlPTyJGZZAeqTybkiXVlbQ7QDoH9keIamC6ofwmNVwx1mYe6h
	s3gUfZMPgytaDA==|v2-mldsa44-20261206:mldsa44:IUxEn4CBXOzZ4y3w9WHH/nz+xShS
	tbwQj+xmjCtp/5qNcavNJvnr0jM8jFp6Q05sPzr6Ik+PJLcCXszYiFr2RL3vPbWHGAOuEyYa
	TnEGl217ESWwXp6Aag8rjRVirnHkTzqgOOzBkSmMMtdy8i6IyikjCcSQezmXkKNkE8qrt9k3
	fbxyv6tWuWUXhi63bfkW6ym2Hd1qoR7WawIJHN4/L2dmeOOk2tVRn6TrCSf3YckG8jCX+eiS
	OIu7d5Z5SXLoRrhNXu8GW7Ml+FGzg5QE7YEValQ9RdIfj5v2GXhddmXFe+yTMMTCN6Yo7Hy5
	d6PNZv5h8LA3Enlz0yj1iu1fV2VMF4/qywKR4PfMumCUyyANnoAJIZeiEk3hIIZSyM/SFy41
	yF4EpOKl1iCv8T65tK5oabv5A0Z+v2wU0RZjBJlcMS6VjBzEo/BnoxXxkcl62jcM53ma/rmy
	Vn3YAoZ+L9OpunIzgBi3OVH0Cb8V0Vi2tlFrcZL3ypI0eu0v2Uhhr1KOlhBhZ0oI+XWzJzSC
	tp3wTcBg+DYdmMHE6bWjsBIpcBAed+wYDxtRTcUshJEUb8KZu9ilX4EH7tztmojL68VcI9E3
	m7lMGgPSEOeKhFJVnKXsEOKN1FdWi03IgqYQh6y/kmsq379ykeOjhWUhS0WTttlyoNmURHIF
	CPC9Cabw6hN14hWphIHPdO8nb+/+QSYAlwuD+8XCqF56Z3MKJk3vlzJS4YlPhtAq8SX00TLV
	HCG717ePS2Xkf8j/KcNN/6b3eoxwdUpGXJP9EcbYTOvXZQk+nuFSzHjQF2NWKkEdqRrMmGoG
	O0habJRJMk4iBm6dUxJqMlbzVs9UMPbFA0LSctKgJ34tAsHy7B87DWgj/J2h3FyKpOCsRrW+
	1zKm90Iuw4dXOOcXnooDqIE117qULH1A44XMt9AcAgdZUTm3wPjVYc4avJnxaK2PSrklnLl+
	cMP0caif+RnrPa5NMtZBnJOAzxZF6C6Bs8UnW/zXZuxfN8plr193ItYaMPR/wqbuk5bG9iLw
	e8T4qspyUZJoRMc8VnAu+920tMPte9KNi/5JQeGC+RjJVYkmnJORLSLFMq89akXCtEcBwVaa
	ltDi69SpHjoT4PgesGvbFj9QxHaLWrM4xTRRiY3A1YxRXxcHzc3nXyXsG0TcknIdwzpw78Ls
	dJrS7Jo/BBvg42wfsAHtRG4ZPvIHFydwgYTLKHfGXqTM/BSws5qBiMrSwGO+XkRX1BHsYE1C
	HUaOoIIzf+VIxL6zGW06r9BDaZlIIx5fuLz6C0r+RT2qgB35B/wJsp1GQe+XxqwISxi0kCzl
	SebvyJ3uWsgvrVzyOJ4Y0ya/AZ4jEQR3u0dMzpoBG6sniiHBI3AzJmHHHH30ZQ/W196+XTGQ
	+lt4n7hSJi5dpd8wWNdVo2HOB3ovwwTSk7MCWm5peCuhAo4hKoFckbrkc0fq1AGg4OcYFzXV
	4IbM9clBm2jJLOuaXcfqPzIuo4KHA7C1dRU/DRUDg4uk6ul8JrltV2uhqSE/DZE3hAO/2xQW
	N4DJuNe0rJypltweSzqmtL2/QUtptP68wAhkxijCgjDuVRczmdi0KjuJBL4oNEeK4+TxeXPC
	7gXBvFJRrSlRusYRkWrDQR19hmWc31NbsGyfwGVDDAQP3KC1ZfY+jdUbIpYrC3MoG3ptfW6c
	DzIzfC2cDmZl5IGZ/fO7gnpE8Xm/7g1eeFqZKmUnkBOY8LYr8xNSEihI/V3JklMGy8jF/Is+
	PsoRWwy2UkygHmHFrHW0K7PP+Mt3HzIKOTLeLMheDLatBBhjXfkboRzj1Fpt7Ji84aLQ986P
	xyEw+tZpc/HQBQgu8/hBWDIGRHnU83bplPuOt4tlEc2oM0Mz3NqGw9KzuoxwMtNdVJNCfA0A
	PW7gL/nW1hISLXv6QdPadb4r36K1O7SYeD3j+yDCo621Tq5zKEWVkUfNwgJOL52W2KFa4CkX
	F4rK+08Sd8hpIaz2WJ3OPm9nD5xTmjlwCzsShhuxbJ52WzcXWJzTUI931Gyk1p0/0qYp9fYv
	+5LHlKkKbtEiAmQ7aLLEMQy2nyLZVLqAsrMkud2lDPu9i4yNOjdpUv6ZIMapDECzTworf13O
	dBbSa6aJKyRR3znVW4Elj1uNoXrsFoKl0yLWZ0MRf1uqCD5vOqsfHFRaxzCYybjksUuEcEAn
	QDiO8pDQY60HEiK86iyrzHNxJ1wJUfs7xnF/UKJFD/THyiPw2wt/dXIVnTabs5rkguobjSll
	Kfi3UizDdAfu8I+dUFtqtU1v3ESDMywQn5eT22BQEaHtelvr7WJwva6iX3TuNkT16p/DjlZZ
	pzVAfuiZs64e2m2zmOs13uMkdSLCcTW5GBEayqDBP0ZYWoniAD6luwDzx/wkgZcfsIMKr5Fk
	9C/3TsfgG+1jteyzCIlzLICMAP14OPy9NjLlRMKNZv/ls9/drE9oQHNnhzk+XcThAySOMFlj
	UZgbwcpTfbSzxli6IwRFEKwsiX+M74oFPlbmGgGvu3/1eI4WTa3Q8085667xZUv+7XIbCsYL
	hoOZ1o1jufMKNyrUshEdRRSZsliPAsxR92CCKgv7TjFMRyaUxnsZJtO6UKA4L3pQ3fNAmu/r
	1CioFFf3D9TmMGphigJEE68Yxc3qyfPDURB5H9TlfeVuQEixG/cRUi92mGGRlLVZ3baKmtUX
	XJc4pekhY34uZWTkKKgFw0JsLXmCI0fs6ZYL5aOJYLvjQrfYxqnQTnxtCT35vbdMB1K4ab24
	df3X/VIM3Kcjxb/9iyzTB47RiVKLJcr4UzeYjKAKmtAd/P6FdwX9KnTUPUcTTTHsW9dV+6uq
	c7AL5dCTuMv2VHL+0lk8InK+4y+z+nOmFPteaWNUG84nnwOZIOzO2rw2Jiu0c4zjH9BzX3yy
	nEveNRATQZxIgY/bG/TykBilklOw+L6Uc6GN3AqhK2DO2Yia6qpyz+ZTcRgwrITtO8Wni9qb
	0IKs120X5hj8eCND1PsOlUEcmvgbU9ypYIfdIXhsVt4lBe1LaVvXbT3MHfrgyV8S5Cyd6dRg
	17oNyLZXujOoqKvVkXwoMggVxsxGEEQhLjNEiU1ugz16iwTWZz+dbOW2rojZgSo6TH+HmbbP
	2tzt+AAEDBwqQ0ljam5/nK/K2+/19vg0TFFfYmNnd4CttcbQ5PoaICQpRFRWjqLGAAAAAAAA
	AAAAAAAAAAAAAAAAAAAAAAAAAAseLTc=|v2-rsa-20261206:rsa-sha256:lxePaqxPMCh7
	ty6mdespjAAuUtfKRrba1xsgm8/B6Sg9hgd43ugzfkodSsa9rlVbJnJobFA+cnsZCgfdAxFu
	TxMWOjk1TWTwTgya92WUBSwdVqC3AyJs1WP26QKPZn+pd2hSmP6Nbm++qOwBg/2ySoUj2Yjl
	z6bFth4EI3X9hBJ35L2hPQGykP9XR8a0h322WbG8FNC5DgWuORrPwzYaXhzFUhOBy4mKkGr0
	u2NvCxwCMu61BvgqBh9rLIvq/qumgrp8jSEESD2ZUwV/7TO3eMsjp0wAnHv8mSkide5tPBKP
	N61u4ho0rJERmaft157WHL0O43eO3vKb9foueaR6+Q==;
From: =?utf-8?q?Barnab=C3=A1s_Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>
Date: Sun, 27 Dec 2026 09:34:27 +0100
Subject: [PATCH 1/2] dt-bindings: arm: qcom: Add Xiaomi Redmi 7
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261227-xiaomi-onclite-v1-1-be74722d614f@mainlining.org>
References: <20261227-xiaomi-onclite-v1-0-be74722d614f@mainlining.org>
In-Reply-To: <20261227-xiaomi-onclite-v1-0-be74722d614f@mainlining.org>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, 
 =?utf-8?q?Barnab=C3=A1s_Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798360469; l=699;
 i=barnabas.czeman@mainlining.org; s=20240730; h=from:subject:message-id;
 bh=hXmfUzF95V84XHAn01/R61tQdnYCwKfsGo4+h6rAlbA=;
 b=9ywd7PJ8IjjRtEGDMVmCqCfmS16tDOujsWbsngFnvMaLIHFhvmzccuNOidY2YRM/ztKlfm8/w
 5rHMR1zmDZjC5Yge5vDmv1oj6rWM+o/yU+2RcZjiogPsvo27LPOcZtN
X-Developer-Key: i=barnabas.czeman@mainlining.org; a=ed25519;
 pk=TWUSIGgwW/Sn4xnX25nw+lszj1AT/A3bzkahn7EhOFc=

Document SDM632 based Xiaomi Redmi 7 (onclite).

Signed-off-by: Barnabás Czémán <barnabas.czeman@mainlining.org>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index d659fb000036..f0a6f370b80c 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -1003,6 +1003,7 @@ properties:
           - enum:
               - fairphone,fp3
               - motorola,ocean
+              - xiaomi,onclite
           - const: qcom,sdm632
 
       - items:

-- 
2.98.0

