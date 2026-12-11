Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007694;
	b=wMSqmstU1KdRlKlcKEnHTVZ1lj/t0k2aiosUAy7yadJE/PY5NGoCHgaifB+6jzHxqhfs
	 kc67/mdrO9qJu6xnWQbGsaJh256jmnn/yT5obMIErSb+jwbaxGHij9I+5JVji73MeE2Ir
	 RHl3gC/JGpYrTGPBm5EdzkMJouaerWQA1jjVLjJk7jPEUxhd/agAvovDuBtUhjjW6XRfq
	 QIZ1Z1GGUjd5E42n/3B66X5IJHR8Qc47uYG41UJ9aTHH3smf2WFlHHePHi4uR/kQKxVnm
	 tQJugrMAFrpilh820f59lFYPVP1rFUvn+Ou2TSG7U6/3ZtF77HBgBJroQvQmnKuDvHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=3dNEwetdJLiniYbLSKvXd/RrkrtSSl3L6HzQU2Yq5+s=;
	b=uPmVBN95ZS/f8fsuXXcDkNGukBu98bpMqD4mKmkB+CLkTXK1+lbxV7pJXRhTnSvJg9vs
	 2n28st8kqNKuTWKclasiXomMNxt6C+45YYJ/C/fJpnEaxVD0mVsfCIusjgn6LaiTjQrQ9
	 m9Yagxi8AAq6Jz3rL20hH0jxqyOcKMAH/T7noD5X9gAZ7xCVRj4nGmbTcHHW+EFbcP0dK
	 SFNlfxQxFjthRzeOA98U6bYrc8rrxQrBY37y05yjsO4v9ri7THzlgD5KuCKhV4lRHrsOt
	 EWjwgttF5bTqa/MsnZQkuotVLuX2z3pTgZSB1C3zfeDUzHhhevM8ypST6841kICjq6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xZbE5x6w;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71F0C606A329
	for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 16:48:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71F0C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xZbE5x6w
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso1298535a12.3
        for <phone-devel@vger.kernel.org>; Fri, 11 Dec 2026 08:48:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007693; x=1797612493; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3dNEwetdJLiniYbLSKvXd/RrkrtSSl3L6HzQU2Yq5+s=;
        b=xZbE5x6wMwKYMNBmSv+XQdGbB6/IW1gpiKtZDmik3FpYzLan7jf86sNzxiFoEsbUdl
         yGsdxeaUCu0bMj0r2/8dMOIrLjEEaStiMsh/m1gFIsTDc0Ew3qI85ev2b1IS346aBdDD
         vp4ukMXlxOhnUYewdvWToKmOitSbrcOtDLCbWthQDyWaFjKaqbJVISq5LWv4DNSZ5KoR
         z8iTtwxn9FqX/juhgyLt8kP7Ydd/M8z27SGtvPkVbWU6KjhvEDDgTiosx+qz+pbPQuzB
         7rX9L5r9kiQT/m+qJH33j6gYd5ap8Jzk43aLQHrPzZzYe13t6c1Q9wk9gJnjif89BkwU
         6eHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007693; x=1797612493;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3dNEwetdJLiniYbLSKvXd/RrkrtSSl3L6HzQU2Yq5+s=;
        b=tgXNKPKvS5iB+sPoYZvj/+NtYI5jkKLkbk3Tdyjvy2zlGtfxkEHLgrg7xA2CFDMnLs
         EMQXHfBckX4CvvdJsA+fBObJz+X4CgkX3OqVYS+7JJWVWRJ7nse8u+V428pgeVStIMt9
         +pKr/p2dN5vC8wCqBlpo0MsJsOHI/SxPY2yp1bEtlYT7nHwyMEkrFvSn0gCHBZAKVuVc
         qjcz8u1AZRfnwsGXukZsTQ+ZYyOI0rzXzrblv0OMCKZuFdCsm2u6LI7IyBwxbTlK8kvo
         5uLOlhmiMHop1l4A9DP2vT5DIz61QYj9jOBRug/nnLyLbi5tfd7EY84ff5b2SyU53+K5
         FiHw==
X-Forwarded-Encrypted: i=1; AL+hErHNvhM7oF34XwB+bV/oy4GxhdM22/8L3Wo0ksp0eQ1ZTk526uxPfg6gzTlIHPmo89srwLteeQmn24WEaw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEwEXZhqJiNzHWRui7tN4RoO0uap6Kz5HtjLq/f/tJAVgHUQsV1
	uxHE+LQ915cHI32N/oEqo/Ye/k6b4r5WL9+xGJCTM3T7CsO8/pQaoSXu
X-Gm-Gg: AZFdTZcwCDpwcoIePFsNtgXmfiS5wUs/PqGav/KRxCyXuGoABxWYxS2lOXAvLvYl8IR
	Jq+CM53RRww1CDH7QQ7dVLk4OKAs5ANzpC2EDqXJvTHmDvvkQdS/7f4GeNDqXoIQojOSYCOHqeJ
	ov6YyzPrett7WC8+hd1x2UHNtt6h93TjVcqey8rAs4PGQ0MRLEwrFOpNBhx8awcDs5bF9uDcFfd
	5ogEZfGrdLgWle5B8MfMuIgq9keQD8Zfb/wUdo43AoQ+k2sx7q9gccoG6eSEbXhUG73n1yKhF4k
	gx2Ih97GhWxKVklJP6ViPtru35S/zAxQOJbM1AiUpkZxBjwtC/oX0kLuR2GzPuTkkweOcbA7fQC
	03MWa0khFcUjDAa2OVcGwX3qZqWoXkDhzMtQSgeiJ4KIalDT1xUNRnwVrACLpmifFrumnCeFQGC
	5lfNGgcNtDd6mFjE6W6wHwH9AMPAsp09SFe8hsyyUidwEmTZzmB6a0aB9OJUmaCqARiE+36llrP
	mwGAarxZ3XkiOa9gDHvfME+qnESOHbznKmXNaoNauKitXedMMDNVzR/21GlkWdgNNviVCq0tQji
	WlHPlgjW+IuxfSYnHSWnfEuFDs4eE3lfSqx+D+POfdA=
X-Received: by 2002:a05:6402:90c:b0:6b6:f22a:8def with SMTP id 4fb4d7f45d1cf-6c16d64eeffmr2334130a12.34.1797007692881;
        Fri, 11 Dec 2026 08:48:12 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5568sm864335a12.1.2026.12.11.08.48.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:48:12 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Fri, 11 Dec 2026 18:47:59 +0200
Subject: [PATCH v4 2/7] arm64: dts: qcom: sc7180: Mark ADSP as non-secure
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
Message-Id: <20261211-sm7125-samsung-remoteprocs-v4-2-6373edc3cf60@gmail.com>
References: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
In-Reply-To: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Stephen Boyd <swboyd@chromium.org>, 
 Nikita Travkin <nikita@trvn.ru>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 stable@vger.kernel.org, Erikas Bitovtas <erikas99876@gmail.com>, 
 linux-remoteproc@vger.kernel.org, Vitalii Skorkin <nikroks@mainlining.org>
X-Mailer: b4 0.15.2

From: Vitalii Skorkin <nikroks@mainlining.org>

Mark SC7180 as non-secure so user can run arbitrary programs in
non-secure contexts on it.

Fixes: a3d5fb3b084c ("arm64: dts: qcom: sc7180: Add ADSP")
Signed-off-by: Vitalii Skorkin <nikroks@mainlining.org>
Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 arch/arm64/boot/dts/qcom/sc7180.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/sc7180.dtsi b/arch/arm64/boot/dts/qcom/sc7180.dtsi
index edb5575976c6..81aa0edf9dd2 100644
--- a/arch/arm64/boot/dts/qcom/sc7180.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc7180.dtsi
@@ -4026,6 +4026,7 @@ fastrpc {
 					compatible = "qcom,fastrpc";
 					qcom,glink-channels = "fastrpcglink-apps-dsp";
 					label = "adsp";
+					qcom,non-secure-domain;
 					#address-cells = <1>;
 					#size-cells = <0>;
 

-- 
2.56.1

