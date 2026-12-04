Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425185;
	b=dVrB8wYYEqt8H/uG5JJarSGIm2YzsCvG3xxHDAJFL5U7HmkV3e/1SXn5Pa7mzfH2hl8k
	 PJ/qNnQn9t2TGZZ3E2Mt8inyeug4JyEjj5ehA/8Nd6t8WFml80P1O6Xd7NT4fDG892Cm2
	 fY2jqnPAQinUaqXagOu88WsauZWNIXwRtfefNCFyHqVfVMxb1t0V+uPMoHCLg5ytj7wU7
	 gruf70up40wgMZ5ahijWOUVCB9cxo2oBZ1LhcQECkiRXGZWkhYVkXBkwf0YOPMv9bLHva
	 nHHBDhT57y5b4ja/BJuKV/jKWuQcE0iXcB4sM/0/oJKx+pBqT8QOxznccGZfw2CXFLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=lJU204ECnBMNJrIrSvMS4X4TyBN4XmneyKOHzaZl88o=;
	b=LxP8uNkAn+0Q4+x3LjdDSA5aUv6HTIn29LD+1TfkqRaKUfNqIbsivg7bPkhI0r7eTRKS
	 VjK6aywxDMg3ouF4HZW4wmMIylaAv5sM31chuwnwEUTnJnnGjKJ36mcFfoRrg+ZVZ6CaP
	 EEi0yo+uwpcmmk3s6Kz00+fBfWtgqG8NDWv2wsoEOAVgYm+OKofQUheGYHs+WEK79vyBS
	 gZ1+bQF2OHPi6rhIivrdGY2WUiBuqk00sARA2kLtO3d6VqW2YJSM3Rhg4bSDHeU9Ds6Nb
	 33ebg8MrC0nHnzvptlVf7AS0vl3/rAOn0ufGEGok5Mov+gENcDaC93wi6R4y8fD+/QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cQG1rl9C;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B42B0606A32C
	for <phone-devel@vger.kernel.org>; Fri,  4 Dec 2026 22:59:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B42B0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cQG1rl9C
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5bccecba199so1392129e87.1
        for <phone-devel@vger.kernel.org>; Fri, 04 Dec 2026 14:59:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796425183; x=1797029983; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lJU204ECnBMNJrIrSvMS4X4TyBN4XmneyKOHzaZl88o=;
        b=cQG1rl9CEpvSN9lEdHMaR1xXyLPifUylqyTuu52nsIcsAB1l6Qr5bA2C6IooguDUD5
         uExrIPS5dUKJiTUxUOQHHPdX+m5awHhOSjQWiimpHfkljWo9p68B+KQsJtPIh5pHk9uB
         Yw0DEe/TxK9po68ac/tVqs2DPoqF/gS+rXw/AMSgIhCQwqtIs9jRkMZrPVKRw19z/kzl
         h4rUZDOkgnWmf91nEReMm10ONPG4yoTGFRe3aO5p0MaSl0Jh4GYPCDGY8xPSQhzpnGsj
         cvNc+llkenBB5o1PJYkLrXF5I85L5PLcqSkJvZiHsRdljVPligQPCn7LL9S75JlRI4if
         0Dng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796425183; x=1797029983;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lJU204ECnBMNJrIrSvMS4X4TyBN4XmneyKOHzaZl88o=;
        b=mcFPFxrm9nX8k1l/e0BOGWTYjsp/uzuTT2zUO8gBlFbBvQHpG8+nem20YdYm47jwdG
         sPQTjSZkCzCSP99FQ60V3fZZbgXRV9JpcmK3vTfSzZhEZ3nacQXxckrKtHU7TXZZYifn
         NmCuaj/Ue5ELidZKMGkykboZcgp2WkyeTeG2asPXrtNfk24tAomwiqB7guPKHBVsXcTd
         z8wy0GnNy9BnUis4kOY2hYYlAmiAEHOTv22B1YabgLSyAAq7JmR6LoBFnRu567DGlwj9
         tyhq9yA93udxRyCaTgw8btCE2uiiZJZ+BLq5EaXrRoOLztr9LhoMvlRy7VL5170wyoOl
         bRjQ==
X-Forwarded-Encrypted: i=1; AL+hErH08R9CWG1kcP6jw68QaTBMqotm3WB/79XdB538YiF6C6wI4uZ8H81nRXK3mohbjzDHO+mXylDh323utg==@vger.kernel.org
X-Gm-Message-State: AB4q+uF3LJxjbjqZF3MmooOa0GgdlAbKHUFBeHujhQpN0lUJD3Lyz3A1
	x6WbOdZ5rdaq9eoyPDlpV9IhOeo3cNo9LNOExdLnvuj9Mc/K6ocxrg1y
X-Gm-Gg: AZFdTZdsWJ1h/kZAs+fPEC1saApm1PN3Op+EF/Is3gqN1xfw8FfVxxPsJWSE491gU8+
	ctm6JH6XxDFerPPB8/RQ9yy9n9+sfvPxHwkWfI6+4L0u403y9YZYuVWqOsll42NDw550usbWpER
	K2UUuc78Ie4DBMHQlgRUKmXFgaIeismWM5lktK1sON7Lep6V9l/34NwGPJf8PuJmesjZSaF4lda
	/XUjjxZ7Z071+qUFrzpLC89hXJSKevB5pMbm3l2TcBkAHha594bPIYNwjuQQeSubNTXpTVV2T+8
	q7bk3YXTIR98Mjou8jqCGFLBPdm8In5E6G85MAjaLVyys+X038NfjZ0ZmoWlcL4y+7p0d/jDRsB
	TIolfUadQHBrBTybKEqzYm5hh8n8mVJAmXyiN4qMEXLGxb6JDwkFvYNewGPoS/ZcbR33hnBTUep
	PtWfSzxbw0kDZUB3U1/VtToN1HY+P/+FXHn8ZY+g61NYwikXw4fsgtTrU6R4rp9wTdfuIe3Jkl/
	N/prTh/Zu+1MSFI4QOgzXHrj/Io8HgGIasXcNU6FuBpIk5sgBS/exrMbc9TfHBgkRzYy/Or/xsZ
	SDE9uR0rLclZw0ctjzl1YbF3RfjP2uwyY/mR4/QeFOXOhtKrsMTGNVSGnfBVUJKI+sls3wGoILl
	DVW6d6Ss+fS3vSeY4s56glhKf8Fan0H5MfLksWdfpHbylM0m4Ml3rBy370D2NFz31VoWOwB50pk
	sS1maWq2xLP9rDA88UD2kM+dNEj7R9hxE=
X-Received: by 2002:a05:6512:3a90:b0:5be:3c86:f24a with SMTP id 2adb3069b0e04-5c38622a1d4mr942981e87.53.1796425182740;
        Fri, 04 Dec 2026 14:59:42 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384a8947fsm982107e87.55.2026.12.04.14.59.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:59:42 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Fabricio Akio <fabricioakio@gmail.com>
Cc: Casey Connolly <casey.connolly@linaro.org>,
	Sebastian Reichel <sre@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Robin Snyders <robin@snyders.xyz>,
	David Heidelberg <david@ixit.cz>,
	Richard Acayan <mailingradian@gmail.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	phone-devel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/4] power: supply: qcom_smbx: report charger state changes
Date: Sat,  5 Dec 2026 00:59:25 +0200
Message-ID: <20261204225926.630082-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261003-qcom-smbx-chg-state-change-v1-2-fffaef446932@gmail.com>
References: <20261003-qcom-smbx-chg-state-change-v1-0-fffaef446932@gmail.com> <20261003-qcom-smbx-chg-state-change-v1-2-fffaef446932@gmail.com>
Content-Type: text/plain; charset="us-ascii"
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

On Sat, Oct 03, 2026 at 04:45:22PM -0300, Fabricio Akio wrote:
> Nothing notifies consumers when the charging state changes on its own,
> as when a charge completes, so they can keep a stale status.
>
> Request the chg-state-change interrupt when the device tree provides
> it, and notify consumers when it fires.

Tested on a Xiaomi Mi 9 SE (SDM712, PM660) with patches 1-3 on top of
the sdm670-mainline 7.3.7 tree and the phone's device tree, which is not
upstream yet. With the battery full on the charger, the interrupt fired
when the cable was pulled, and again about a second after it was plugged
back in, when the charger went from "Not charging" back to "Full". The
usb-plugin count moved separately.

Tested-by: Andrey Derkach <gabin278@gmail.com> # Xiaomi Mi 9 SE (PM660)
