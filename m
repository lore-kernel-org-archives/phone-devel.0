Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466186;
	b=QTSso6v5atHaimg2fUMQ+5KJoD/s+X1I494DrloeWONeip0zrGe7qK4ep12yf8RUH2MP
	 6Hs36pzP6NBXy4CXfz4rBwcw32qtln2BTAPsGjwpPneDWHWfPoYv/6l77X9Y0FCjHqWN7
	 aNOSfVfMn/PtUKRDz5B8xYOSsC87O/oxjhNFsziYiWoakZpmjJwIoRiBqNyI/ps5qqpuP
	 YY1SCBpavTLnz2okJTln4xqn9JU4WVAMrGTdY+M+toSOn+zy8WWv7ewJq42GF0dwyWO0x
	 sRFR02xODPrjWpga2QQy/slM8WE6HN16KfSXMII49Ck1EvHZkl4eTh1n0f8HK3l9rDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZiSOOPLRHw8NjAZZDeWt/nNumt68ndiWHh9Byfh8PaQ=;
	b=sEIoiVV4Mx//6c0lonUmBJunN5F84eAH+Fg1crgFBSl+aTzQ7R5v6J5XZclHJWFqJqxt
	 sw8ewM82jI1pxJhViDhLZqAyBJgGVx+R7v9h5iHgzKXVNbffxeZ0tEwaE7G8OkdZ8Dk76
	 xTsK1qdyla5uIWhnu1eLX5TBp+jLi5u/d60tLKdRGD0fNogWVn8WiwFBQY4dN0BhoFx8s
	 j0avTBjAizkg56wMo922KI+70Y5Ba9ZQ4XfHJrZGziZDz6Xax7QH2dyNdsL7+YlqgbsjU
	 V3G1B4kJXK8KLH+cXVRD+LqnEw342z+5Ic8Xwm5cd5G9LSRSktfZUSm+E54Zzb02eUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ebrqinVB;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DB8760A2630
	for <phone-devel@vger.kernel.org>; Thu, 17 Dec 2026 00:09:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DB8760A2630
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ebrqinVB
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so876235e9.1
        for <phone-devel@vger.kernel.org>; Wed, 16 Dec 2026 16:09:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466183; x=1798070983; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZiSOOPLRHw8NjAZZDeWt/nNumt68ndiWHh9Byfh8PaQ=;
        b=ebrqinVB+D3pR6bISKFRDzkCVsUBGelvQe/4FmpdDAL0HnsJ50XOpTZu1et0JER4Gy
         sMbMPFSgQ2YWqRtH588roQqRkr8/cMiPprzhFwnOBpUYgfqPAGt2Ne7dbuK7sA1/iETy
         EV11iwvnynDHq/8MPtUcxtNXHf6Ap1X5EEcChCzFV8+d0X65JNTbFBCpZhEHBOYk9ZqH
         XQhkCUFtxCUlymzy9zTY5D4luM47DT3ezwjJqOek8o5vRRWOk4rU/8HtxOKifnv1EK5I
         LfzccuI/7/ZnIqyAvtjJd7ZPrOcvIELZH0LoCd6Lc413oJXYRoH1pOydtesnEtj7/VQ1
         +wBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466183; x=1798070983;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZiSOOPLRHw8NjAZZDeWt/nNumt68ndiWHh9Byfh8PaQ=;
        b=RMHP/MbOBLiBZvUqfWuk4J+UP+K3ixTIv7yP9XR7t7Ibkqpc38LI47imEwWWKcWW20
         YmRHXTYJeaDA+cX4k8vLVteO5XhMlapbiOQZt+wdlOK3FYFQYydbuE7SvL4YIMfZ7nu5
         kMlRy0bVAHEQWrGuKdOuEJ2cQtyL1qwnKpVr+gRzLHa1M0XeaSidw0NCKqEWkL40nSEz
         bzbVbatKA3WQh7WVL2AvW85uGtBuA67uxtT9d2VrcV5GW57GA7cBlrfASPUZMp7fy8zf
         QG4n7l2lwXxuw8rbPX38QL09/qfj4OUpLZz9UtpVBc9GqXbiHvThd84d+JdCZXlr3e/K
         jfsw==
X-Forwarded-Encrypted: i=1; AL+hErEVkJ788cNJAtOfc4OLAM7jX2UvMJqiFhEACMotldmedcXD6qBaXW4bRkqa0XHxhbAnK4/9oD6CguEYMQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGe00IblkgsNU721zGouZuHHDyvq03zJi5mJftPyZyHgQto6dVV
	ia7yKu9ZrJHniChc5oT/vPkwpd2QQMGQzVYn9+mWzdaf8ExbszduBQsy
X-Gm-Gg: AZFdTZft21ltLIOeLs94Fhp3rZB0COIryeLFxQ8mdTZ71O5AofqGsTLhHfU8vy2b+4Z
	6TF4TaHwWTM9gj6raTokx3mFb/edE0hMAX/5LMgDPwyNcbTD5M1zBq2cKlfUiPQs0mi86bkPLRu
	tw+/UHIrt+YCQNfVXAdzzj2BGSBVF+qQlk52j0c5yeOSfY4giwOHAh13JU9YOyXdXelfx5h/QtA
	Iz8mQCydiJwCb2x3LcL3sa5ikXWJHgV/eC6BmC738vewzKfZt4iU1K7yoRZL3kClBI1/RJ1egLX
	v7LF3+xjU32cEUxrB7W9lTqp+XnEcGRkgRq8oJNB962I1M6cbo0Y6rpCbAObJFtEIggdlbintvk
	0SkBXE+xcmvVk5PtEb34dlXNYkkiR3ibjhgTvJrPhyaW8MqlC1t+JR85vLWg7+fNh/lTq95uo09
	x/BgZVktw0V4fXVk5LNmJ+a88DVBcoYl1obtnXh8LmpXbrYW3MeSaKMGEtMWKSTuaP2BeytA3yA
	7vBDPvHWvbo2gABfAA+bpC6mziAUmmiYtNb6ZxaGcde7R3gzdeDD1UkK61DJq8kfc8MCuvuVHwK
	XJ9vMmfoEJFJED0gksY32hykn04Gvyy8P/EtYADWKQgXTQ1AnyCq801hMGl3skPyEpG9Ox+fqEL
	+Vk888oY46TkD5R2oKGr2sE50V4y/u0zuqtnJgPyn0xioSRrRSNRdnSM=
X-Received: by 2002:a05:600c:4f0f:b0:4bd:92fa:2589 with SMTP id 5b1f17b1804b1-4bd9df4daa8mr2623555e9.3.1797466182747;
        Wed, 16 Dec 2026 16:09:42 -0800 (PST)
Received: from DavidArch.internal (catv-78-139-0-46.catv.fixed.one.hu. [78.139.0.46])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd928130efsm69272545e9.0.2026.12.16.16.09.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:09:42 -0800 (PST)
From: David Virag <virag.david003@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>
Cc: David Virag <virag.david003@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Umer Uddin <umer.uddin@mentallysanemainliners.org>,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: [PATCH v4] dt-bindings: usb: samsung,exynos-dwc3: Add Exynos7885 support
Date: Thu, 17 Dec 2026 01:09:24 +0100
Message-ID: <20261217000926.2255516-1-virag.david003@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Exynos7885 SoC has a DWC3 compatible USB controller, so it can reuse the
existing Exynos glue layer. It is also compatible with the Exynos850
variant. Document Exynos7885 compatible.

Signed-off-by: David Virag <virag.david003@gmail.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
---
This patch is split from a set consisting of DWC3, PHY, and DT patches
to support USB on the Exynos7885 SoC [1].

[1] https://lore.kernel.org/linux-samsung-soc/20261125145458.2594179-1-virag.david003@gmail.com/T/

Changes in v2:
 - Use samsung,exynos850-dwusb3 fallback compatible

Changes in v3:
 - Use an enum with the exynos990 entry to keep the exynos850-compatible
   entries together and keep code clean.

Changes in v4:
 - Split DWC3 patch out of the set
 - Add Reviewed-by tag

 Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml b/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
index 8af0143c3e47..f62e3ed82257 100644
--- a/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
+++ b/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
@@ -24,6 +24,9 @@ properties:
       - items:
           - const: samsung,exynos8890-dwusb3
           - const: samsung,exynos7-dwusb3
+      - items:
+          - const: samsung,exynos7885-dwusb3
+          - const: samsung,exynos850-dwusb3
       - items:
           - const: samsung,exynos990-dwusb3
           - const: samsung,exynos850-dwusb3
-- 
2.56.1

