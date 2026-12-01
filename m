Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140897;
	b=Jk1+KNf2jv5WikKsaJb65vRW1DGM1L6sSIQT7t/meHKjScp4s7k4pywSlAmUQauFNK1s
	 wW1mAylrYttDLP6Em/58amZ6L+5wWc4koK18HQgrcotZoZh2gVTx6oOl9JkihqmK7ljNb
	 bS5T9Dw7lj04DqzNRmAG6X9bo/fru4Jwe17SbOho/K8W4904zi5Uh6JwjmkLQat+eEerl
	 el1U3s/4peGXHc/+C0nl6Njs6Dr65g5oeG5O7Ni6C7yUpE1Z4EIX6IF0dxwK+rqRyh8Vr
	 lH87+QoRc2qCGxZRu+hUIsvs3rhiIHGP13gdYBzBf0XGZ4rW486DZYXszxchl1TZ+HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=lMl5IXbGHa83E06NU1k/TONKS+5EE6baG36YERm3uw0=;
	b=hULvgvM+0eHMeCe9gk4AlNFSc8ODCTKYBq2IFARRT3+ScZn4mf11XM8XyT5T8K4CCOhB
	 pSIFRdBpJ/FOsv8mKCxnf6CLb2Nor8CxHivCp/2ycKXqne16jG+RqxjIJD55z6vw5abBy
	 TJ4n7FQZNerGR+FybUitkggpdlP/fmOxO6A6JPZBND4A/ZYohq/qoddqjNEdS+QtrADmr
	 sRqXpX+y0KnOYd3CrkX4rXLoaIpEKz7HCS3u/Qa3ryO4A5vfEHWBWAzzBmRqQ50+Kyo5q
	 /8vQCrlgTTc6HbVV+zt3P0LLEvuf0ZgCVY/AcnzvYc8gxJJRYHPv+YH7CUTclvZ3itg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=1S8NK+3n;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A919606A32C
	for <phone-devel@vger.kernel.org>; Tue,  1 Dec 2026 16:01:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A919606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=1S8NK+3n
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so13094915a12.0
        for <phone-devel@vger.kernel.org>; Tue, 01 Dec 2026 08:01:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1796140896; x=1796745696; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lMl5IXbGHa83E06NU1k/TONKS+5EE6baG36YERm3uw0=;
        b=1S8NK+3nhzA97rs7xeRQFaFl6HRfnmQyhqHRWo+UyVkUzzvgjSLxbWGfxsiTbOWpNz
         LOXX7oIQXcKygG6O/qyHXB6FiRuQHqPA2nsvmmtX/aKpv0JegcDnayq6h3ZHfVyirsaH
         RCnoLZ6nQzuXq1F620VsyU9PemKZvo3Sdye7hEXJjqLGmS5oKdktBCWxwYyOEY12wvB+
         tXmwxq30p7efZDgIZkrYOwcqHo3DmfJ1WqqjBRFvgjdZtTQklXhZweiy5M1htEAAzN0l
         NmdkAzcw1GfocqhBKMXs2rK62s0E4doKlqe2TYXvY1yewF0D7TVky7gkvL3vZoCVXlvB
         FYnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140896; x=1796745696;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lMl5IXbGHa83E06NU1k/TONKS+5EE6baG36YERm3uw0=;
        b=SfY5Gi76ggZolzv7/VswWVZxPkGoFjxpMDizWpbH4MJK541kie2ggL15lwelgszirI
         rOZ64jvfPEeVS19dzRQw+1kCR9H+biNG8Tny5X6aaIFo1rxvHOmKCxDsUwHawjvcPt+P
         o8pkFAP6gs4itRn/v0tzNgGwlg2bowtAsHRCB/8l/Xgqi3pBQjh4B90K+vtIBIb6tJpd
         RUzOd9PVUiLj3+QNxBrc1k6sYqTUwRjirrqDliy+uKrbNzzLdcryNFsmpjEOtqbATqv7
         23bEqoKJQFLS/YnI+HPZYRMNI4ZPbXSiLy1tljt539ci3beWuwVhDo69W/x+Mri24UPr
         M/rw==
X-Forwarded-Encrypted: i=1; AL+hErGR08licm/FPLZJ6uTyN57y6Ng9DL23yrOjSpxgXq3hwZXIXk0BdYHQhkDC2+Mb5BerNfrsjJGuLvnXNg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/VYs5+TJw4/cmUU6XmvyNm/XttxXeURQOeNDmLvqHEh85S7adi
	0pKMnciAsKQx/DrSWpoeyxPU1vedMBeNm1nybup4N+j99EkjiYjZfyBpMsfUHr0LlLc=
X-Gm-Gg: AZFdTZdhapIcnVXi0yDhevVGlDQRiccqLdQ+snxnHa3s/1OCt9CmLJFEv6jlEkb3aO5
	tLlXZkqY8aN3xeaLFqn6cetBB11DHljhA72W1Vh99veKQJ2acafsWtSCi3lUJoAAWlYIvzY5TQj
	WwnIRLzt+isOWUeiZnFpry1QyMG6DdHgMiidx6VXUweMybPMZZqge+StyvBBulmKyBwJoP1a2L5
	2YvinK5HabTYucWYGSe5wBHJKcX2Qx1UiY4TD3akFsl8Nr3p7dAce9XzQKWKaPv9R2hbK87NFQE
	8mXNy2kZDndnGtDISXCo78XgPyEdnOM2fMVlQhir7vTnAMT5jAk8DEa9+MkWIVdHyypcNcwIoXR
	UMaRhiCYChr3zIQCudWg+X6tiuRflz7j9NsHoqkTpm7mD9PgG7dMCaO8zE4mrkHYTeUV+ZErLdv
	z/XJEjCT8Z29tPSe6XBswjtVE874rCI95M6PZt0sVH8tsA9PPK/yrfY/gc+ukIx4rv00trCzy6l
	UYwwGDgapcojuO6mRL8OXCMy0BgnhV49oF5PjiQCybEkvGtuli4rahMO6Yq/SnRUvMP5Qzh2acu
	xIH2dJdNLMydsPK/mLhhWoaI7G+DX8aF8Y4vDBJjB1rrmCfJb3+AaMvG82GeptQyLTRiyDPx5II
	TO14UdTo=
X-Received: by 2002:a05:6402:1813:b0:6bc:4863:5704 with SMTP id 4fb4d7f45d1cf-6bc48635b62mr1293522a12.31.1796140895917;
        Tue, 01 Dec 2026 08:01:35 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370e8ad0sm15395305a12.18.2026.12.01.08.01.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:01:35 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Tue, 01 Dec 2026 17:01:18 +0100
Subject: [PATCH v2 1/2] dt-bindings: media: qcom,sm8650-camss: Fix swapped
 clocks in example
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
Message-Id: <20261201-sm8650-camss-clocks-v2-1-aa78a823751b@fairphone.com>
References: <20261201-sm8650-camss-clocks-v2-0-aa78a823751b@fairphone.com>
In-Reply-To: <20261201-sm8650-camss-clocks-v2-0-aa78a823751b@fairphone.com>
To: Bryan O'Donoghue <bod@kernel.org>, 
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796140894; l=1920;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=H4QjsnvIbg9JkMc4Cz5Mkrg1qyb1fGwXrk0DnzQSSLo=;
 b=4DB6+6Crf8BDzdh7NkSNARwlXJsc5hP1z32Rpo2at30+4oxuFYgrzH/l96upJAv9zKltWTEnN
 B/xZarxqKCnCejgB6QCHyhu22CExxGd3WD0N2Kxp10jmaPGyh7UKKzd
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

While CSI PHY 0 uses CSIPHY0_CLK for "csiphy0" and CSI0PHYTIMER_CLK for
"csiphy0_timer", the CSI PHYs 1-5 have those swapped around.

Fix this situation by swapping the clocks around to match.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml b/Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml
index 9c8de722601e..4d9f37915196 100644
--- a/Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml
+++ b/Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml
@@ -254,16 +254,16 @@ examples:
                      <&camcc CAM_CC_CSID_CLK>,
                      <&camcc CAM_CC_CSIPHY0_CLK>,
                      <&camcc CAM_CC_CSI0PHYTIMER_CLK>,
-                     <&camcc CAM_CC_CSI1PHYTIMER_CLK>,
                      <&camcc CAM_CC_CSIPHY1_CLK>,
-                     <&camcc CAM_CC_CSI2PHYTIMER_CLK>,
+                     <&camcc CAM_CC_CSI1PHYTIMER_CLK>,
                      <&camcc CAM_CC_CSIPHY2_CLK>,
-                     <&camcc CAM_CC_CSI3PHYTIMER_CLK>,
+                     <&camcc CAM_CC_CSI2PHYTIMER_CLK>,
                      <&camcc CAM_CC_CSIPHY3_CLK>,
-                     <&camcc CAM_CC_CSI4PHYTIMER_CLK>,
+                     <&camcc CAM_CC_CSI3PHYTIMER_CLK>,
                      <&camcc CAM_CC_CSIPHY4_CLK>,
-                     <&camcc CAM_CC_CSI5PHYTIMER_CLK>,
+                     <&camcc CAM_CC_CSI4PHYTIMER_CLK>,
                      <&camcc CAM_CC_CSIPHY5_CLK>,
+                     <&camcc CAM_CC_CSI5PHYTIMER_CLK>,
                      <&camcc CAM_CC_CSID_CSIPHY_RX_CLK>,
                      <&gcc GCC_CAMERA_HF_AXI_CLK>,
                      <&camcc CAM_CC_QDSS_DEBUG_XO_CLK>,

-- 
2.56.1

