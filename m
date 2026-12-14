Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260803;
	b=MOKytuCIhiEYFARt2ob0KrxY8yMD1FVP4YipKOvn6ggfX9ErQUpAqoI+Ny6aYUEA3F8S
	 M6fkBEmGkda7WXRDbr7Pc0Sl1bCAmhS/J2d8gXYEkjRjwg/CK4HL55pLyN8yY79bc9fXV
	 m+mzDlwaa1V1b+Q4lagHcf5s1sEp0/fJc74UONF5gaNhUh5D7q5jP0BRjL2H/kXK/KEfm
	 RLzGAX7CZhC+L1lHC2qGh1R41faymgIz+3ZWX07qWkku/nqO03oSvjqKhl3r07rPKq4Kh
	 MHQFlRSowU7/JuwFNdQPQRoYWyMgDAKqKI7//mDTyu8JbYugsBmgbtjpnRHCmnMPbEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HjLOiwk0ie6M8+w2un3xIPklJSrSY1hfHtamDhfUqQk=;
	b=AOOQmWBBsJVrsF788pLV9bxhX/+MXBC/BjKAZINLj5E6Gz9eOCKELeh6HUWNNKDd/AWY
	 n1ovyKW6peCWnW7JeilMf+0wcUN+E4kXRHeAWrSJUe1Fum1PycN4/el+2MoLK2HMRK9aY
	 BPbTz2EszbfA/v3f2KHqypeHhnnhF5hMKMvGy11T6z7ICj5UzZ1a7kyfSVLm0HNlT6Ky9
	 m4X6VmkgSbyyj3zKT3tIhar0Yempgp6SY5wGsWVqA9j7FRoxkWSQM81gPThDbqkfILarZ
	 6ydCZyXcztgT6FNZYU9riZMKqlB5LhWPeA/LSGnutH70VchqxA6RgAtCLJmRHJDFViA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLpJgjdx;
	arc=none smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9527606A329
	for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 15:06:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9527606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLpJgjdx
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c39f13dde3so2816214e87.1
        for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 07:06:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797260801; x=1797865601; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HjLOiwk0ie6M8+w2un3xIPklJSrSY1hfHtamDhfUqQk=;
        b=gLpJgjdxsa6UfFZdGLnBojJoyS9O1LuI1fEDzS/E3ujcZzPHcWjYTspmtqYvEa6Jka
         zmOMizgzgehXP3cS/W2sXTTVH1HkSG3brcqkO9cGlys++sUnb6RYZTq+PQwbQW0JJe/V
         jfeG8CIk6eTg1GJtD4BbbNlWRnUhow7TxaDCWY4S33AV7mAvqh3Nm1H72YLaySR+R1wN
         DJSNsZrE47kkeNYhyBDqmQ0iXCe5y2d5YF7TnBovwpak2700yGztL4hKk5RL7OiJn587
         QSOYYsN65LUk9ayiDexhog8eXRrdf2nTH9UCpx3hB4THrK+OM2r9N4fEyzHcnyGVjNGF
         0iDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260801; x=1797865601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HjLOiwk0ie6M8+w2un3xIPklJSrSY1hfHtamDhfUqQk=;
        b=p47r/tH5RsIDXE0j3pbz+Qv7Kqajd3zhmPrQpQzB/Glqb17Lb4dH4vqTrk9ZpXIiKn
         etd+zpjuzN2fP4YAXWFaPcuGWiZw6yS1z7AS8Dhrvxd8/jO0hGQzhQnLqBKX4FyVozIi
         QNOe8l01eM3RYl09oqX89cGaju22FwTfW/UKRzaGGSXA3OrT5S1SUh6ZFal/Fp8XHOoU
         idw0CcNRpEyZH19ANM+eY97Dv0sFHnPwlbBFyfWA55jHFuus4BDcJOAxi7+8V6uHqb1I
         hWTjP98Fr0vuQyXsqRdebEXeqL/IEqyQJDsCKzOEOfTXpnjol9bPF4axC5rSbMlOBsXp
         0PuA==
X-Forwarded-Encrypted: i=1; AL+hErHWzYcQ20bTUT1VaUVKXlY0qFD6XizUJvhFX5FCZ9FJg3nVE9pEDrJ/5xhzVTPWKRZAlSXd0W6kpl9Law==@vger.kernel.org
X-Gm-Message-State: AB4q+uGQBRs3rXDEwBUYwXpOSxXMeGNQ0ss5hblHUv1YeFskCTMpPS3j
	pQOtdSPxsE/v+xTCuYg61/vy9x5IWF++ylAK9ZzCcZDJyBF6VVacRL5j
X-Gm-Gg: AZFdTZdjpuz2pmhg57VaTVtqfc55dPnaU6V7qrJ0u2pol6U3e+G/oKV+dDdsVFLuFBP
	hJYlYB3jjbxzukPqEKLWuntYaKCjNHXzz551b4JTNom0QvfXWb46jEga7r8oKAWlnORXtfPkZ7/
	7vX0EpdarONWmQn9jub4pYoE6tpqsEsak2nZcTf6bWYs9qW5SSxbOusw6Qpls7TSN5zFDgz8BA4
	sZArN1gnuraafzz4wOaqBWswi5OvTLt4oIaau+JczikTA7pfz+PT7ZENsTLNsIeq48UzZ+3VObD
	F02NMMEV/e0KQLoQFIVFvHdFYFdUa2LfrPIL+iVl+MLqJnWYradejk2yKWzyowq2Fc4sdNxK4I4
	YApl3Y2rH+4if39r1PTinuXzOcPJZSAd5onnK9l+8ET/alR0LwboqKqacUw9YvWN2OK92bMGZiL
	ZAjeOhxqmlc/3IFUTSsOmaBPT+a4KrPExWUDeTR2BM3WkTy69KmGVKckvIytT1wjYQFQK8zAmK0
	L6+ZrpeCJClhvXixVifFO7ESu+vbqm6uSP6qEawU+1nWts0rNu7LrCr2YCNDzHNq7h6iO20UzK+
	NXpS5JqZOuvmLcRDsjd4BFPHtr1U/eCk5XKr+BYdcRxPqMMCJEomSje72u2fk/MIVhEXqUyEepC
	6TjO0xS1PaaApy8IfN6U6Op1Ye1ZlM1L2b0kuaKCSf9h85bGGyMPhPZZk+2VLy17kazYiUJURCt
	fqHwexDBxhh8ww75nGN0eSOuBP8unmtWyFjVaDFZjmbAxTEDieB6A6
X-Received: by 2002:ac2:5691:0:b0:5c1:4beb:c7df with SMTP id 2adb3069b0e04-5c5160fbc05mr1736980e87.62.1797260800693;
        Mon, 14 Dec 2026 07:06:40 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af8a2efsm1429174e87.20.2026.12.14.07.06.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:06:40 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Alexey Minnekhanov <alexeymin@minlexx.ru>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 2/2] drm/panel: novatek-nt36672a: Add Tianma panel for Lenovo S5 Pro
Date: Mon, 14 Dec 2026 17:06:20 +0200
Message-ID: <20261214150620.107790-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-268735@kernel.org>
References: <20261214143351.94173-1-gabin278@gmail.com> <20261214143351.94173-3-gabin278@gmail.com> <sashiko-outbox-268735@kernel.org>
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

On Mon, 14 Dec 2026 14:42:02 +0000, sashiko-bot@kernel.org wrote:
> Should mipi_dsi_dcs_exit_sleep_mode_multi() and the 70 ms delay come
> before mipi_dsi_dcs_set_display_on_multi()?

No, this order is the vendor's. The stock on-command for this panel
(qcom,mdss_dsi_nt36672a_tianma_fhd_video) ends with display on (0x29,
no delay) and then exit sleep (0x11, 70 ms), and the driver sends the
same. The panel works with it: it comes up on every boot, and the
picture was right after three screen off/on cycles.
panel-jdi-fhd-r63452.c uses the same order.

If there is a v2, I will add a comment saying the order comes from the
vendor sequence.
