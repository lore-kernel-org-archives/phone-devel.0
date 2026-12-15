Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376287;
	b=u3MPIhYATp32YLt97hPNs3iRpPhfBtU04IMyINRg4Dr4HvuEHJ5punKd9E3doB/kNhiw
	 f3na9Oy01lCYqRCZJVT8ztoPCpHuMi9agkHxJVlRjSag80eFscu0lxI/w1hpMYsiGRKYm
	 54e/9Xiqbb2A9aD7EN5jXBFF1iF4xhFJhXuKfRGbBUDJiZtePp6CHeqA32OJLAexIuhdD
	 v67eGev3sM8uPZXyw7+nUCaUxVB00we6QxWK26pjPCDb2IWT97vGbVLajMRW/2H5UaBF0
	 4Dk7RaYJs9mzOClYXNWiSiATxMT2TAhpyCX5m6IoclAeP1ulmhNYesjPHj3+7/XOKxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RJQ5dXUR9QQ0gbirq3S1OsXybNgiXG+RKVLDT1L29IA=;
	b=W3IClaypMt9rPC2YRI2lt0/0risufPk1IpWb/ku6LKvFKRrwgpNyTNt9zYoFtfx2ue/T
	 LSLMko+054+3w3gRLC1N9jACgHouJj5s4A8htWHIRTsolDF5P6LCkChUTsQEIKZvs5qwo
	 o1y5+j95WHH4zamwfSfiPt1tHq69THrvbUREDXcAAJ4tLfoKKCtTLxsbicw8//tMnNddu
	 /agfRMbqgtUL8OLD67OTjyW/4aBwu5SzoFEF1FWafuCErWYCdUjxZEn++t4/qpgEqMfV5
	 cW9gEI4G1GfDF2EwDv1Xrm7KHyGiokaAST1nkLQoFDozWeoFswI+L70ZAUO/PGNCCOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E4EE13lC;
	arc=none smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B99F606A31D
	for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 23:11:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B99F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E4EE13lC
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b03abeb440so10224121fa.0
        for <phone-devel@vger.kernel.org>; Tue, 15 Dec 2026 15:11:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797376285; x=1797981085; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RJQ5dXUR9QQ0gbirq3S1OsXybNgiXG+RKVLDT1L29IA=;
        b=E4EE13lCNYW3PCtHu/FGlDfFCc0R5c9viO/t8LQfGiCzKu6P+nyxmzRsBB8uUvs1ky
         owRQ9I7z5DBX64cBXnF7B+Wo0//kIQxleqsI9AHPc5+oIbUNRonWeu7/zLpwXcH2lj7l
         d8huDGFFc7Vsl1MKcnu97+vGutYQheXkSoIguOMLAPCKpEbkpgAlRfk7AxXydVIRStKr
         dhlqOvxgxJ5UmEa5c+O392KYa5M8HaVlFs9SU+vjsNGqWuGuqxDXCobc8q5Jmg1eALCi
         JHD4kWfZqqOkIYSbc1pzS0bZ0/VIA7SqMGCaCvh0is7DpUuN+iwQmX9H5RahO4Wcn+yE
         mNgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797376285; x=1797981085;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RJQ5dXUR9QQ0gbirq3S1OsXybNgiXG+RKVLDT1L29IA=;
        b=O1IJvn3VRbAm2Y6fFY9FQ6muPYhUoSvVVNSpYqM0cavXoJG2uJwVGj6Ct6XmBZqJ/q
         Cs8YwV8PSdj6XS+5LUUTt1tA+WCcC97jNCTtaRSDgoy9ZrDll/y/kM1KjUuC2sbCQYaD
         RQ7MsWFbBjKcZ/sGhKuyq0srzWCtNWf7Jz+2adhB1f0Nx40AV2paSaACCoBD/NqP0OAn
         xjbp8GfLwanhr5PKDtWgw4ssabHR+uE2maDToSPr+DR4OY9we7wc7+uK/03yW2pOBky2
         pLSmAWOgyV+p0zDHFYVZWi3cx6mB8SG7PNyIVvatvH1U/wQLnbc0DdK1tK0QQ3Fr2h9F
         7+GQ==
X-Forwarded-Encrypted: i=1; AL+hErHxEcnnFlfcIAlKriS6ZT9oOCDfnFRlPX5SCTLPb6LnmtDXX7BjFS43BLN45suSYdRiRpjVFGd+e7UtCQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHaDVoIeCIwSdy9z2E3L4VjHdm0Qgqi5NDE8swM3AF/zoItA4Df
	BGRy54LhwGu+lVdakjvXl39G8I5c0lozw6Oswb7Cios67N36WZzPHxIC
X-Gm-Gg: AZFdTZfk6Phx6rM2+gaq7SmbPGw4PyZrzr0SAP9+2h9wDqPx7j/ozPGQNUQPBHFakb2
	8FkVGA0iwVHtfnf+ea8rgFEzNB6cgf1J+O/s43U97EQT+Me9D8b54ZAUzcZmWvwpCGTOi+Zw2bi
	w3Fkjz1KMN6mbJ9bLr5s4bRVCh8Thj014vda+gUA0S3PJLFs2xUWbWymMOkGyE7zih9Q8MnlAH0
	F3+AGrw1E3jYD3N+4fA3UJ/wX4FJKYV3jqD5pbjIk9UHqyyPzcaqLDOHHiBCSMUMn6HPdttpnYc
	JjfRjL++KQgvTNeyNnCEZMgDdtOPhe+o26C/zAZ2/3hTO8J/xRTlfctwxh1SvNZpJEDkVVwTUwI
	pWG4s+kq5v4PPFa03TOsgKs/o3F1QITZQf3G99dQv/mpnABdW27d8FT6IDY9RgCRLY1NhB1pRO7
	RFaW5o5DhFQHaacIBWb04nhfdv0zSH2svhjfjPD4Ecf84nSzeROGtg5YqX5BkriJH+h+8VDKeNJ
	sB+w7vz+d+jLBzQwiu43aeBHEppzJzZxTqDSbEqjJ7/sFXJc8uIBQReJ3xKwtBDVtLncmyKpSg2
	n/dqcxt0UqWeuaV7hW2DrhSx43FXy4jX7rcE+yR7doTctGAtrsc2vhT5UnP1M4H5DEObW37SNnL
	+0YI2AXm1TLCTOB7MAJ4HGL3KajswuR4rX5W4T51HX+eFxt2SnsA5xbiCB6Y7VbV4R5DzycoXOA
	rTiPjqXaBD8gVHShvTt6cAj3fODMPQ3OTqECSeYSN942mzONyDgNN2
X-Received: by 2002:a05:651c:3612:b0:3ae:25db:8a10 with SMTP id 38308e7fff4ca-3b9c96ff4c2mr2602901fa.18.1797376285112;
        Tue, 15 Dec 2026 15:11:25 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9dee80fc3sm1746431fa.30.2026.12.15.15.11.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:11:24 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Alexey Minnekhanov <alexeymin@minlexx.ru>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: David Heidelberg <david@ixit.cz>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: [PATCH v2 1/2] dt-bindings: display: novatek,nt36672a: Add Tianma TL062FVMC32-01
Date: Wed, 16 Dec 2026 01:10:17 +0200
Message-ID: <20261215231018.168707-2-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215231018.168707-1-gabin278@gmail.com>
References: <20261215231018.168707-1-gabin278@gmail.com>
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

Add the Tianma TL062FVMC32-01 panel, used in the Lenovo S5 Pro
(lenovo-sprout).

Signed-off-by: Andrey Derkach <gabin278@gmail.com>
---
 .../devicetree/bindings/display/panel/novatek,nt36672a.yaml      | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml b/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml
index a2222eb6add0..05fc1e350206 100644
--- a/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml
+++ b/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml
@@ -23,6 +23,7 @@ properties:
           - shenchao,fhdplus-video
           - tianma,fhd-video
           - tianma,tl060fvxs16-00
+          - tianma,tl062fvmc32-01
           - tianma,tl063fvmc43-02
           - tianma,tl063fvmca01-00
           - txdkj,txdi600yanpa-43v3
-- 
2.53.0

