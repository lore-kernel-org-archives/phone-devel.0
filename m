Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854071;
	b=fX7KKxBw9HvY3c6R8O+9jTb1dD24Exo2z/3GhqEYyKlZzPdqNCnbmWOPeXM43In8z4fC
	 MVWbxSNQWcajDNwVtyoFiVG7g5cJuJGwA8PmW9JhLy0iBGte47HeyZVndIZIBfvoA+q0k
	 54KJySHv0uSzC9FQdwMNbtmy4usuGlwq/JrjXYSg+hmoFTjFFkoxgY1qAStloXYlbOWpN
	 /UQvv7tWp9Y/aazBTm5HDyrMlbhTGfc2BeIZh74aeYEa/jg7FeRelgjG5quV9tLb7OZRW
	 3Qn4dO7huYmisBFPk2xW935JVj1SF6EiFf/LeCac3i4ZLTex76e2i3IFsc+dorJ2Gpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=/ZenLyt7faLB0pVkorOlbIOogk2D1pWrNPOTtSF17lE=;
	b=Am2UAFFoQP8jEw7G82gNSjt+pArd0IA7d6gBwiPpDMSTEPCPuxKrTpM3Z1LSXzGTI0ng
	 zmihXkCbmsQhjDqiDnrdEc1dMpp9FU+m/6leyDvLlHLWvugppUI++gIUGn+4yLuLxNYea
	 BBbNv5DIgeepMcs54w21nfEeEAL6Xg7fjBZ6gV0aT5FFnKrFUndYUMPfyzPmsfJ6SjP3G
	 QI4TNUf/O9+dJIqZbgF4VMavo+jFRrBaE595QJ+0NghgZV6o1IunP7/knQQOyzdJwhFHh
	 Jb0BP7wu/Hx7LGDZs0LOIYNk+jglyYGnnQYDO202Wm53XAEbE5PqRt25TiYJdZhOnHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NXVZOdZX;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D2AD606A32F
	for <phone-devel@vger.kernel.org>; Wed,  9 Dec 2026 22:07:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D2AD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NXVZOdZX
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c525b413cceso230689466b.1
        for <phone-devel@vger.kernel.org>; Wed, 09 Dec 2026 14:07:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796854069; x=1797458869; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/ZenLyt7faLB0pVkorOlbIOogk2D1pWrNPOTtSF17lE=;
        b=NXVZOdZXogVOqw6/f+N0BmXQApBtkHFHAdyoTbfer+3+isAklxRYfCUuHsyj1OaVKp
         Tp/3GSgBZ9OaadpDw1w/kxfZkxhd3ZW0sipN3MrwSleugk7X1QBQuW3zpdywjuksjTsL
         /c51RXTm9gyk97mA11w0Zbd+/5H6mQK1SWskrb+9QDW/zVLqrup2qUZsHLaJJl8fRWrd
         cZ0oM3ZNGIQkLwI9+W8e+ZftPZQllDnNJx5wRPnMOidHNp4L4tK3SvJ83wCWpXnNgWzy
         jwsc4hN+HRt46TR4+7fqD/0DPeqh7HsZKbgUC/dsfbAY+23w6MYtvE9w5F85gJ5drgwN
         Hs3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796854069; x=1797458869;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/ZenLyt7faLB0pVkorOlbIOogk2D1pWrNPOTtSF17lE=;
        b=idm2ETEcgoFVxj1+NoozTdj7Tkp2hgZd5mdgSiTdI+EQWhqY7EdkWbkx/47U8MK1nb
         G2cjjB4rcoa7/eokrIn1NmIsYFjOhVdymcTJIbY7Tk5YcUQFOg9EAOhVF8PC6ydFJld6
         +HJGOIjXv8kfxmd29bawYGHoeljAnGKWdPZCdjggXa1h7stqxGOBd7hLveH1XSe590i6
         spvqmgFe/JA3rX1y9fugdiD0oG3Lk6fV+XSOpftXhSY4a4MmMEaqCbDNxedpp9QBJIP9
         vNM4CjVgqpzHvg39Ai8w2q/ECEntlLndFgKERlEup5Ugk23mytn+klOaxpk+zfcpYgcH
         pNPg==
X-Forwarded-Encrypted: i=1; AL+hErG4P8sum2WM1uyQgUMa7JTNLFQ3PNeG+e5wr17SmALKQEbxVRdt5noaBWmQ9Bfa+l5w5j+R5oj9KP4K7A==@vger.kernel.org
X-Gm-Message-State: AB4q+uGZZbYaEY8O+3UNGEt2V1zZ5XdEfgD6sOk6jAVLFgo5pGlUUSnp
	3WKGUr2iEfiFRDLa49MvB2IUnVu7dvUeNcSKspRMRZRSbiodW983LdW/
X-Gm-Gg: AZFdTZfJdYlV5xsx415h74y5L1Eso0890JL2WkZY2yxjxa1QupHyV3uRUnvFIP22VEb
	UIdlpISrc7htaq3T3fsIxmqmJQY1CzYaHnlwbVnadH1SoQTcEIXb4fiMlbrrCzlDuA85G34q84U
	bjvxP/+2aNeCayeaW6klC+J9TC4hMD3TzuyUzMe3YuQCJbknuYJFl1DHtl4Us7nmwLcN2j4FhO+
	WZkqFWT6xQQxroOCCnf1IUXglnJUpAoiF4cr0U3hCP8pCnuDW2VB5zwDwUIL3cmUXwZbxbQ4PV8
	Qn1iPd2eZMESeNbWBHjI5vorcJdJhtBcQlUkxBOe3J+6P4DN9ZzAduRzwkB2nhc8Ge/ICwE9zmi
	luHBzUZ+ToxZKLOBEZLR4185M3dnLJqs06Y3XDN2WFEPCHFgIYoZWhEKLmJEkc+VpO1i8KCJM3o
	krNAWvAGyqujCiY42+8ipivxLSO4bWRq9GaCz0YBqFYL/rLWz6nVxuOSkj5zkcOpFShmX74GQnq
	NZmc1/hfCZOpdzry4NhO8eNvK3VSchVkiqMB8xzTcs15SSY0zwk2iNTnJ0J/Y2MP84ApnB4qUu+
	cU8URxxUXKgqI2XLMF5IGSo95tzoRKaGskNPrwQ1SHThDyZQFyspLo0F9Rzt2WYd
X-Received: by 2002:a17:906:1710:b0:c51:b3bf:14da with SMTP id a640c23a62f3a-c5596606a44mr257736966b.39.1796854069344;
        Wed, 09 Dec 2026 14:07:49 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7c13sm116321966b.20.2026.12.09.14.07.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:07:49 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Thu, 10 Dec 2026 00:07:39 +0200
Subject: [PATCH v3 4/7] soc: qcom: pd-mapper: Add SM7125 support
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
Message-Id: <20261210-sm7125-samsung-remoteprocs-v3-4-1362e367ffa3@gmail.com>
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 Erikas Bitovtas <erikas99876@gmail.com>, linux-remoteproc@vger.kernel.org, 
 Vitalii Skorkin <nikroksm@mail.ru>, 
 Vitalii Skorkin <nikroks@mainlining.org>
X-Mailer: b4 0.15.2

From: Vitalii Skorkin <nikroksm@mail.ru>

SM7125 uses the same protection domains as SC7180. Add it to the list of
supported platforms.

Signed-off-by: Vitalii Skorkin <nikroks@mainlining.org>
Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 drivers/soc/qcom/qcom_pd_mapper.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/soc/qcom/qcom_pd_mapper.c b/drivers/soc/qcom/qcom_pd_mapper.c
index 7abf830423dc..3733d1244833 100644
--- a/drivers/soc/qcom/qcom_pd_mapper.c
+++ b/drivers/soc/qcom/qcom_pd_mapper.c
@@ -686,6 +686,7 @@ static const struct of_device_id qcom_pdm_domains[] __maybe_unused = {
 	{ .compatible = "qcom,sm6115", .data = sm6115_domains, },
 	{ .compatible = "qcom,sm6125", .data = sm6115_domains, },
 	{ .compatible = "qcom,sm6350", .data = sm6350_domains, },
+	{ .compatible = "qcom,sm7125", .data = sc7180_domains, },
 	{ .compatible = "qcom,sm7150", .data = sm7150_domains, },
 	{ .compatible = "qcom,sm7225", .data = sm6350_domains, },
 	{ .compatible = "qcom,sm7325", .data = sc7280_domains, },

-- 
2.56.1

