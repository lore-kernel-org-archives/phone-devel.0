Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979741;
	b=XKmjzC41LL8oCucoqUAqHsezQk/h98qMzoookLQzFUgt+tjGxuAoMxws4t7glJ3rbz7u
	 4hNa9KhXjnjFVV+qTRjvkdlWMA5NgHSziTDmrBIV1JeLcKKx7BoMRMgpn2hGA+PVA4rA8
	 /x+vlfnHbuzQSwE7ww1VSVSd5RCFIV94YZzT9JF3EprCGnRtvpwIL+tpgJ9Q3SBXLrBMX
	 Dh+Xbd1BgkNBmbMHCKXhvayMxvfLtxKL/oxjfIXOnjQ7Q10zeXBDNi3ATQtozbtR1RCHP
	 iomGv48nNwbYs+HD/HKkKJ5gHDoiP4nzn+X6ddxI8d+snp4kDxEDw6+LrLbBI11Cs/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=tY3nsCWRi7+ozW9bqwqIHjv5GOhK8X9XvFhV+MnG30o=;
	b=dAQKQg4WDUbP5nPVyfYSB6hFD8sxwhKc//l/X7eUmdlYg3gjsoRK2r4QBx40rbV99tgI
	 gsP+lx/3Vxy/t+9j3FBjrQoOhgPqOqQfalYZd9kL1CuZ+dCunpedQQM6/54xk8ytk9iRR
	 bFkV9bfc4MAyaoYef5gGI98bi4PJnD7bPHSO7e1aPRMFfWUgu2KggHO1av2PBCKpGmxNs
	 I4Si7hJsdYcOb11Ga5GYimUjgM4uAoe5OwyVcqeQ/LvJHfFmfY3KmVwJePsxqX8N9WeRv
	 LmUcrVNc4+RxzZMhs06OeJ/KxQabhFhuRlGnebYECNIFWI0RkYmAbKEYptcp7uVR6TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b="V/Q34P3i";
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38F62606A680
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 09:02:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38F62606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=V/Q34P3i
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c530a7692bcso100247866b.2
        for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 01:02:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1796979738; x=1797584538; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tY3nsCWRi7+ozW9bqwqIHjv5GOhK8X9XvFhV+MnG30o=;
        b=V/Q34P3iXFXr9waDgf3xrFtpokZLKIpvK0JDKbegnDhCaV4VakIevNKMMEfSgOv6zE
         pU3pl97UuhFePJojC2P5wWaiUeetCG+51aFJruPGYwd9lCCwq1G/0sUBJ4m8HlTYYiQp
         BuAiocDwdxaAFC4vno2yex3YLOG/4zNbfPwSD13Alqcac9La7QD0FqgvK6joZGBFSR69
         pA0ThLIuohMTmfiXccQz8EcDNdV/LNI0igfjX3Az2dnnZfZa6Z7QHQKyMRTjkEaXDnuj
         5k45WtkOZML3T7y5PhuN0vVkxPQel528OzIlG7YwTp2AI66OaYfm5Em/2ttCbhh2Ul4l
         DrMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979738; x=1797584538;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=tY3nsCWRi7+ozW9bqwqIHjv5GOhK8X9XvFhV+MnG30o=;
        b=18qzoaKXn0aqO9oGNTVx4DWtinywvC4KsNPmBG59+uzCQYu/Oc1lLQw79GW6Nwe2C3
         Lc5zfL83F7gHCu5Fv+zrlf9lRtZVMwmyyRxBS43xQoFoSG0CvXcrCp+V+1QjW/qzZKYv
         VHKyitq4fqOkyE7EubXMgJgZQxSNVqs7+20yeHP8D2f3ZdFk6cWXaj049WzCkqpyWBoM
         8P/sdgmC5cVLhvqpxyFJcURkRkJohrs+ohXx345pn1uZoRWOa2V92Xpw7WrXOCJPGsqe
         PDQctEm1aXagXJCjywlJtlwPcbVkbALOvOLUluGpYvtKU9rbecraNnxghNNrm+osfkhx
         2pJg==
X-Forwarded-Encrypted: i=1; AL+hErF1vLGmG6mDGMUNFjWREj892XIpYbcwJm+Qs1IWmoCIVtBy2ztLY6w0k/GYCtW7I/6QyMU61BZunS3OnQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGa2tOJNKi3eao7FvpFZMtLUZcVWZZ3BouLzBVBYWmBnXQHfTTs
	uWW0C/HrUNd/6Yy+wFKd+ese42f45Ek4tEg/HeekxI4tKLLDs4PNy+L5lEXbXK6yd9bPyzECK2k
	Yyi61
X-Gm-Gg: AZFdTZeZZNFLATqdRx+B+0OwZktDksZuT5RaqDoaIFJKzd0csC9JI+cuZgJBUsy0Cus
	GgTVhqvqJe8q7Ql5zowq2g6wTMg5KJ5Hlc1tjXiLg2OGGAOYMIPt85Ry1Mt7wdgDBN6VKABO62p
	KuN0DSyj7dOch8LCgyLrCfA8MR9wONsN+hKZJ40CD5LxBpcEXZKwfrdDy2SdN1Xayy20YdZSIvs
	pK7t4Z5THvdSuFEugyCthFEE6O+dUY5Yb2s93iAK/gUaACYyFy+0kgQ+fsYRVMZSEafH/k8o0fH
	vvkeyQI5maCwfMBE89NYwmRrbH8W/na8RcPXRIDF1dYsbcDZrbKi3h8j98o30GKRFv3W4SwIRgX
	PlapAzhxso3r7hoBclggz5GpAARmeFPKtWeYp1RcROcIQ75xfhDvLdSoSNn2Prps5kVw665ht8o
	dq0UZk9yHdhVLwZNYqQZeuiA2sKAaQ8PCn9I80uPL6/0eCIddNz9/HT3miCUrYlU50aEUT9CLak
	jLg+GIWybe6eUG1gb/VGghzi13ScFzWYXDZQ3ApT365vbeh5N6GzjqbbO4DfBjH/0LVFB9FwZgW
	Oly3XVl3twAotwbfgS9K9aAtK0aHD43sKlYHnyfTmjWMQThTgwOZ5pMin6AjqxJItcW7+gMcY0r
	+a/5Qrh7jecrswJP7RIqg7FOcP/oxOw==
X-Received: by 2002:a17:907:fdca:b0:c55:8852:5272 with SMTP id a640c23a62f3a-c55d151d3a1mr112790966b.47.1796979738193;
        Fri, 11 Dec 2026 01:02:18 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d094ff44sm60362166b.26.2026.12.11.01.02.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:02:17 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 11 Dec 2026 10:02:15 +0100
Subject: [PATCH] arm64: dts: qcom: milos-fairphone-fp6: Enable GPU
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
Message-Id: <20261211-fp6-gpu-v1-1-2059105a9356@fairphone.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2NywqDMBBFf0Vm3QETU4v+SnER42inYEzzKIL47
 02bLg+ce88BgTxTgL46wNObA282g7hUYB7aLoQ8ZQZZy1ZIIXB2LS4u4a3RoutIKHWdINvO08z
 77+k+FA5pfJKJ3/nf8PRKORGLBqMOhGZbV459ZWmPWDK1guE8P1LzmRScAAAA
X-Change-ID: 20261211-fp6-gpu-73a199e1445d
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796979737; l=933;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=Qad7flezcf+y6Z5G+R/aRARniaeN9wX6hO71OYnfrfc=;
 b=diS9oWnwVZm4/XzdiVESA/nve/jOG5dbYtgLZxA6QfoloIY8M5bLF4RqAmvY9WUoEST/e8UhT
 2TIprlxSh3sB640IHoNNHS5k7U7sNVAFErDk7t9bkve4EIW7LYtb4gK
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Configure the path for the zap shader firmware and enable the GPU.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/boot/dts/qcom/milos-fairphone-fp6.dts | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/milos-fairphone-fp6.dts b/arch/arm64/boot/dts/qcom/milos-fairphone-fp6.dts
index 0799645a4380..5869fa61496c 100644
--- a/arch/arm64/boot/dts/qcom/milos-fairphone-fp6.dts
+++ b/arch/arm64/boot/dts/qcom/milos-fairphone-fp6.dts
@@ -662,6 +662,14 @@ &gcc {
 			   <GCC_PCIE_1_SLV_AXI_CLK>, <GCC_PCIE_1_SLV_Q2A_AXI_CLK>;
 };
 
+&gpu {
+	status = "okay";
+};
+
+&gpu_zap_shader {
+	firmware-name = "qcom/milos/fairphone/fp6/gen80300_zap.mbn";
+};
+
 &i2c1 {
 	/* Samsung NFC @ 0x27 */
 

---
base-commit: 43e43ba26bd6085bf63c91fb6ea07fb4195b43ce
change-id: 20261211-fp6-gpu-73a199e1445d

Best regards,
--  
Luca Weiss <luca.weiss@fairphone.com>

