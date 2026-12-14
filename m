Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257524;
	b=h3Buos8eq8namM/IhJSlic6ub1yW1RXXX9yGytmaDs8DpHdDExidzGUlwBH/2ectTz9T
	 tcbI60C9ZrT8YI7cHSZP9v669UOGq2ot2ovhxo/viqV/w7ZDdRvM7OQcamGc9amX3mPMM
	 oQA4CYp3vTSdEsJtkjodm0DItQnPw5CxuHuTE8J7DLsuduMhb21D5xC3yUKoWyBr/5Xv+
	 OXid+6b/YvFdvy+WRNHk95Ok6qopbkq2R05SIcPBP7J0hvO3FjCgQrOcKvsxjCKNNb0Oj
	 m5VpRPTaCMwh7Nb5v35NaWuCY2BzVc/mTbzgjJHopsvMPqC2NPLyO2fz+Ky2ZCp+6qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OqUIaZZeBiaZS49bzb6L7zdkTzKldhrxgUxme708oDA=;
	b=btykju0ZgyzBhKtqIE8oNqIV08ahZ27JZKd8StV01CVi/ONzlB34ddxUUqE4K/Dx2+aE
	 cxs3zSRIiSgxuexDM4DdCtCPdMP4c6BeXKs2k1yBWQH3nboGonxuloOuVZIcsDGUbHSdP
	 kn174z/Aq0FK1GP9BXOtRB/FbIzsy8p3pUVXfw9yq885+VONVf9Kp3b7u+zz+EvhInCTs
	 eexyem+aJtw/kiFR7GOTwpNxAER642zO+j0PsnrurUreaNH/7l1WqnXwLKtmYJPwk+cMw
	 y6a4Dr9/2PbeuKq6s2I/E21r71md6jpfy4yTnhXYFKnPQ5hx17kKMYiIuwrVZHy+EGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bq4V0JHS;
	arc=none smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49E20606A32F
	for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 14:12:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49E20606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bq4V0JHS
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c3a76cd7f5so2166760e87.2
        for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 06:12:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797257522; x=1797862322; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OqUIaZZeBiaZS49bzb6L7zdkTzKldhrxgUxme708oDA=;
        b=bq4V0JHStYhNo3NwTzB9a2Bw1jpkQBzDHXVY0npA7enBI6Qdh0yiRmJG+coTSH7xOz
         TEA+a2AfRBBSMpEkf1o5Q2AaFCTMkt5YLNfeb0j6X4R5PlAmRWtSsbEvOM87r59YbQzm
         0yxX/nv+U5otdX6knXTBObDzdfHpQ1KY7EKjXyfoH56J/rkYIV2jXATX19I1lb6weKj7
         isXgfeJ+vWvGRNpGLzmoER/B+VSqJrkJvdEee5XgikD8/0XEjU8Fe+qx4BtFXiZYT28N
         hMyNjr9PqJPEdQW04STcY/9jF4fwcSykZsUNIHhRIf8E7XkNgAk/5j14eLInZjEebDoI
         PwLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257522; x=1797862322;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OqUIaZZeBiaZS49bzb6L7zdkTzKldhrxgUxme708oDA=;
        b=VeY0YUkzPz0ti/4PvqTT+g8xSg2Xntwts3JZWq2YespUYsRQyvYbRRtV/orfixncH0
         El4o/wv+DtCdMdnwbbam1WezFBeUsa/Ti+aaLPSPfDR7WXuMaYlaBty5pZr3FmKwpvFk
         68gya5mATIS88SVbUNNyzF5q/gs6VdXnRSEpRetk4KiIiys4ksjM2FvoFrdTLSMGyk4P
         Ad6NoA7PngoDeLDCESewXuGzQtOpiqVmw/XcZX69CDOj/QuLvZY4WsTs/hmtWGNlVzZy
         zrOnT7M7HnE5LDwGOazyAvOXjF+qkSVykkglfGAvOHWoTbSZ15dWc2rZKIRSWya5AuLV
         IFVw==
X-Forwarded-Encrypted: i=1; AL+hErFcYK1TIX8DWbnYzS7Ysw0tmCSkszgDwz8uiQvQKA800tB2rYJ2wwacSm769QO0uYSObdIf0Vconmqmvg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHFEaq5MM823vpC3qxs83YOGxnnPke5INxDo1IkuKkk1tVJj1st
	pvB2IAyRAOZcM1V7c3Sb63RFgnXIYAr/BxfoPrSo6hxZ4VEj88pnyeD2
X-Gm-Gg: AZFdTZe3cwaQavcTgNAcwxMBO0vic1nl9+yzgMaPQm0TIob4dp/22vU03dvShTHcjIN
	OyOYA6Qa8LzSeHFJttO6bnQj5JzCTg7lgbvID4S0ycFdzSHtgI/lCz68Bkg7ZA2a2UjXXB3m/SD
	s4WFRkSkTpuuZuVjebbh7X06bhyQri6avoiWj1ESjwm2fv7tN2YC/9zd3Dvielj/AmvHWlDtljP
	F/NPqrDvP6fb4lt2D3XNvQPVzvtKajl1aUzGDqFtgnyDRUY7TM4otGrIt2sVPS4Owr87tYulgSs
	WYaKMmKjl691ofTNpB5hNs9XSN/KwHshJdTmIA/MZQb0hsVDBuYResNfuI596JYScg5JwylV9a9
	bIFOhJELlRaBB4Ncy6OfbYKPvaGonD7SHMdbdWpudUxqzS4hqTnoXCnpyUfWXzPn43TmDjtVi/M
	LjJXjUOIDlRf8IZd1r12aonrvRSpzEaQtTS7fiVBBwHzba9n8imA11C2OGjLiscnM32vW9Ayor2
	8KWoUlopl7uCr1TjzHkfzvpgJSiVWHOJ+TxMf5gf9w7S0mlBJrTQkmONXPZJr1B53gOuqztEj0q
	kYIH+CmoHhbf7j4aKza28TjReR+iHjdovup3d86qEsmCQk39q2M/TRFBV3b9E38JYUIVxXx7ejX
	wMHqSRPZ8AJDfbYxXdCN6ADX/An8/gPIifj3X3bV8UNMlI4/cvitv/kP55yqjfNSIU38KTaJ+GQ
	OSIb43GFNpWwPiTj86DTPXpng94VMMx9sBg13V+g4og0cZ1h+DvcUQ
X-Received: by 2002:a05:6512:230a:b0:5c3:9e8c:3f7d with SMTP id 2adb3069b0e04-5c51897cf65mr1628405e87.55.1797257522154;
        Mon, 14 Dec 2026 06:12:02 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b5bebf9e04sm11300801fa.6.2026.12.14.06.12.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:12:01 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Alexey Minnekhanov <alexeymin@minlexx.ru>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <quic_abhinavk@quicinc.com>,
	Douglas Anderson <dianders@chromium.org>,
	dri-devel@lists.freedesktop.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH] drm/panel: novatek-nt36672a: Make use of prepare_prev_first
Date: Mon, 14 Dec 2026 16:11:44 +0200
Message-ID: <20261214141144.81485-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214-nt36672a-prepare-prev-first-v1-1-4d9a19fa9608@minlexx.ru>
References: <20261214-nt36672a-prepare-prev-first-v1-1-4d9a19fa9608@minlexx.ru>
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

On Mon, 14 Dec 2026 00:46:03 +0300, Alexey Minnekhanov wrote:
> The DSI link must be powered up to let panel driver to talk to the panel
> during prepare() callback execution. Set the prepare_prev_first flag to
> guarantee this. Errors without this patch look like:
>
> sending dcs data ff 22 failed: -22

Tested on the Lenovo S5 Pro (SDM636, Tianma NT36672A panel), with the
driver from next-20261211 built as a module for a 7.3 kernel. The S5 Pro
panel entry is not upstream yet; I will post it shortly.

Without this patch the first init command fails as above. With it the
panel comes up, and three screen off/on cycles went through with no DSI
errors.

Tested-by: Andrey Derkach <gabin278@gmail.com> # Lenovo S5 Pro
