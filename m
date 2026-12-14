Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258848;
	b=Jtjoqn4ErhDpui+ApiGvVTJAqLyTJVFzz8Res1zsmRVNiuZLw2gxGsQ9DFQoJpg5LTOb
	 EDoUOCxk+Xcpup/vJanpNwF+LMbIJzOiQZDu+f+zjliZTcXjqy23A2grbWNtDJriZDeOO
	 efLUZxW5B0NcXHw3Cn2SfUEqaAMdnNNhQunTL3w320epBehAcVZYSd5X/XY4zWXec/oW2
	 V8CqBKW4bT/VD3zNhNpu/mkYPrkKBk5DRvqIuNvgZAJZg1wCcVnTov96Z+mMHIPTKHzHO
	 v/uYaHjuN/LxvsbnxzowEPuOx7aYR9f4asuT3juQdpCQPEWPEoF/1zmppKIjdM5cwrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RJQ5dXUR9QQ0gbirq3S1OsXybNgiXG+RKVLDT1L29IA=;
	b=xAa7Ul2htR1a0pGyqORAdY6QsaYckMQ3lQqAiMPlaik4FonNl64ZM+HS5TOHG/BzL9Pq
	 L822N2i5iKILzDk8z5tsQg/2zQaHBYIItj2wmfxjE48Njp2eCCrPfa2m3w7c5DDfl5L0V
	 Nch/dMlaczc/rjUvjtD7A/f2psx1aXxBz+ogAp6Kb/ehQprUiRrwpzASdwiTnNChOib+v
	 JCq8n7TqCMwVqkvOzcJliQk+c+skZ+5hp2ztXKvnU37HtYwFmVG6fmD3/az27fM+n84sw
	 2HNcNFuyyEXTTP6jrqZZDglSqOynruWmR9FnTb7h5hTjRdxE6WFQqe38NxdeFSUpl7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ldbvhNB7;
	arc=none smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E38A4606A336
	for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 14:34:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E38A4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ldbvhNB7
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c3a2d841cdso2807757e87.2
        for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 06:34:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797258846; x=1797863646; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RJQ5dXUR9QQ0gbirq3S1OsXybNgiXG+RKVLDT1L29IA=;
        b=ldbvhNB7Z4eMCwe6wA7/3Qi+puzHTgyaEKHGlC0vBJnTxiJOiYV/p7qoqxWripsc1l
         mpZGz+zQL1Vehbb/bX53Aq6VTdH2rghWhQrdPQHbDDwXouhRnj4Z7qXnAkqNbqtk1Q9J
         +cIdeJgMs58PyBFEgaX+Nl5Gu5sIMZHF6izLcaii+0qGvzg3WSP7W2pcD2EgbwC72Y/T
         gpL4kNyNcjlkTgTPyyt/4BVmRePlpG7REGFJJkn15yHeJRlUczUoH8/PYBM2PmREy72b
         oqam3KcDO09qCxHp19ygchJyoPmMZuJ8q/x/O2ZEBKODgJCPX5eNMrNcTHINsPsvbEDD
         HFRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258846; x=1797863646;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RJQ5dXUR9QQ0gbirq3S1OsXybNgiXG+RKVLDT1L29IA=;
        b=od3JvwBtLdfhHQapdxWrjmNocC7bfMiOwzl2HQqAX3Vf0YrtPW/EMpAl8cTCXZQguI
         iQ+0WdpVx8fCmU5S14CwRSt3uwt/Baa8hGuUnoBbAsSlfMjuqG7YnetUP6Vt3+B3Itvb
         dgYaq9ImMdbqlTJfGm3Dquf71o34zslMwjcEfmiXJRk/xvKTF+6g4ZyPZGhVFw+phy4j
         JySEuopmjXfQcYolu0A8iWmq9j81v+dMW5WF+wAHZ0xkUBLgLs+emX++/5XpYuc/zco+
         vYEjCqSKB+Eq5ukveXub/6GLiQlrytjYcOHDGkG2SFf+M1E4wSUiotpFo007LYxp3Do8
         5W6A==
X-Forwarded-Encrypted: i=1; AL+hErGvo0laAlcnc35c9JS1ct4dQm4mdBoxErkkcm6frqgNeii7p64LOesf211BZkyBbP1WjKsS8q8QUN9chg==@vger.kernel.org
X-Gm-Message-State: AB4q+uG2EoZuV4vCd7lbd/WRLwig3JxIPrwGQj8KpT43od/qR/XvwHlB
	BA/0QsLDqOGN11RjiGBYwBdUQ9nl8mk5XUGBDPlpAu15G27K9qyD0ILp
X-Gm-Gg: AZFdTZfYF4oQhqL969nKgoX/iZc2yhAkaZXLaeFTFu7wFKcpJzh8o/UbZRb1N88WizU
	ZGm6p5Jf2O2Imet1xTuaUcY4V0DtNn+sB7yFdSa2MazR+svvxsMupSI85Pa4TgdFLJR+IaO6bJi
	KSOlKLEoXOGz3MybcvWz+bHGl9XlY3NIlXLDavZuKk95TySxb3kjH5xo1d0U+YNlifH+tNV8OEf
	rVtfKKQZv6i5B89CagECwWxtm43pwMHFAQ0MkqU4IgdBZKlJffONRkq2Q4CdRs+bgh249rJDIcM
	/eHdfECxfnRVHy3eUPKraPs/3aOPFBCw1GIt/xzevh8P1nDbyADdMHBluuziOE3Qd3P73sVcEoB
	xSWQdD2Sb2BLSRztecRLqW/8zqkDxjZY4C0uLuuUSQL2MbaRe5ukZY2GHJ5DhFecxJoq2rKD/cN
	Ff25EAT5t1KAw/YfZ5xtH+Yx9qJfmcL91nbLe+ygVdI9BeW0a/1BU3utdmMlCvqfzJ9WjmOa8HQ
	IzcRIqdDBY8X6zO0PdDNnKj4WbxI2QcV2jJd27bas3Z66eGvVbBmz5r1cIts8z0USng2pDC7VpZ
	OM1T6hZN5fcod2kFV/snH0UvsF0pQuTgU3h624jMiiIbhmzJjidYeved1EINb0lo5XixahSaqt7
	J4goVv2gp1/x6L6i1JhwsAmScRbdTYnZFUXXnD0AUmUZ1WqyK2ZQ/DMRM9/yHgF6HmcUk7vNSMS
	SgyC5Gx7ABjmMACh3QY3eJT9EVlUqJ3ZPBApReSFCuf4C7X40druIE
X-Received: by 2002:a05:6512:250c:b0:5c3:a4ef:df16 with SMTP id 2adb3069b0e04-5c51609565cmr1713707e87.11.1797258845775;
        Mon, 14 Dec 2026 06:34:05 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af89b67sm1464436e87.21.2026.12.14.06.34.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:34:05 -0800 (PST)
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
Cc: Sumit Semwal <sumits@kernel.org>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: display: novatek,nt36672a: Add Tianma TL062FVMC32-01
Date: Mon, 14 Dec 2026 16:33:50 +0200
Message-ID: <20261214143351.94173-2-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214143351.94173-1-gabin278@gmail.com>
References: <20261214143351.94173-1-gabin278@gmail.com>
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

