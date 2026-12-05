Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796493851;
	b=DH/TDs/8BzYir9kTXXWIZZdoAYfKLlgF+cMvU8N/0AR9nZDeaRV+CtlxhuVXHA0eKhRi
	 AyeJqOgfmDhAj0Qc5UvsBdbYkm8lRfy1UGOnML3uIAOF7vqmbvtrBHNTpZQi7Mda4PPHX
	 Ba4RlEWUfcaa08yN09Sgfegr19F5+yImFjdYC+3s1sMjKm8IUKsnAyIEDYU0LVibQHqbI
	 kav/hGLkpmA0mWoEWPMBoCZYieTgsbEDyCTrJCvamjMVpjoOc1qPl8R4IG0DYE1R6WXyF
	 Xk8c6vlSt6nLwiqQWoKJ8JxK+W4LR+GhFwup7RbOdn23ar2Rk7YbZCGO8BwCk2VqNrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796493851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=8TXEb2/hZCKrTzilMTdLTSR+kQFsxpzoiBs7+uzXpak=;
	b=zPlrcZgTE02fePqFBaeJP/psOByP1NBzjHfYuraNn8VIdIKpRafMdqnbReRQM7vuYs+M
	 +UZhpbLcK55ZavaeypHsMj5BP7BsdACF5OBUyOhjq/VXRNYffgjAA9nDzfdUo4CNpi99c
	 V0Rt71tt8ruQBACwgD4s4lhGHCO8xB4C1+44UVNE6O7Zy3hsJXWeRASBd7863tyKa/rvX
	 EVaB9WJSjqoC2Jdd6kbZBdQsvAvSUIU17mNOkxATFlA4fWfvd++ZzMifYeqtBpEGz7FHq
	 G/7HonM2WQw6hTgrmg6FUKzFDCmFyZEN1oIORMJS4pJEZm90+UhWltteLTCmnIoMaTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hM7xj2NY;
	arc=none smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2226E606A33D
	for <phone-devel@vger.kernel.org>; Sat,  5 Dec 2026 18:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2226E606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hM7xj2NY
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c126f80426so1924532e87.1
        for <phone-devel@vger.kernel.org>; Sat, 05 Dec 2026 10:04:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796493849; x=1797098649; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8TXEb2/hZCKrTzilMTdLTSR+kQFsxpzoiBs7+uzXpak=;
        b=hM7xj2NYsYasNLmQAn0id1bcNUg+UjtEw4knJCVJfG+HgQXOdTayEDssN/V9TwcLvs
         liC9/OoIG8+RIPXdQl0LpALNmV+nVrYY3ksetP44F+5iQb3IFTBxjsBZJhelTImh22K9
         ++Z2a9DgJF8yQM9+qwCRk5E/2zAbwHG7BpHcqs0g8epQy00HMOBm3vIjpZxlc262enev
         2c4YpRwgDXsuxUHwXv3tyk8TAxYvXWTSnK8zGhAMexPpGG+DpoktU8Zdxj1j5+hlDNZM
         IFSzDTTKhykrr4FeAmHi9KfKjgqAZyQZn/e2rL/VKBFjR9046oZLQKLIgFh3PgtL6CE5
         VGdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796493849; x=1797098649;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8TXEb2/hZCKrTzilMTdLTSR+kQFsxpzoiBs7+uzXpak=;
        b=Uv0YpEAgcnHlSA4DOAxpvQyRo1x6Q6zZvuS+AK8AlTFJSf8ChN2Vm1A7iVhI3QIF49
         Gk6A07RtlEFGyiVtCOnGOQuGHEH0IVAyioZ1x+TsLNBLLMJR6mi15/6OB9Ta8z3k2h+5
         U1kVpDXQmvGR8ECnymptThSFQG0UHmCERsLoZd5gv9HvvZqZLIkLDZ80W1OaszN0jNuZ
         auUNRxpwzx5/ADlOwuVprPh8BVIe74ND5QaA6TYj83BcEDBs97x8dmi2nPU41pyhAdrt
         +1/8oPfdV97jZlhz2x1y/uv5AilkQRebFGPTPmmnaqbpvsUWJfY/st4EYZiuH2EiZRx3
         JNXQ==
X-Forwarded-Encrypted: i=1; AL+hErFmwSTFYG91u00CDobXkI2aQRznqwP6U1cNanwkztODPcDSKIN7uxZx8tr7eVycdpge8Pog/C8CpSgkXg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHJM04meGuLWwimS7l5LuOCg+tV3kQh2Sdc3gVrNWMYuEc8BF7/
	C/5aC8HLvjQ0yVO0HmGlcpxteUu3kxU1fHKEybYIx+lyhHaEVOtKm5ym
X-Gm-Gg: AZFdTZeeVNsHLrNKNlZP8LEcImuM6l698+r3MLCxW4s/8jzG62Ak6jFkGoRuP/luoxK
	xh+4c7A6JaSzOAoQPsk9N+J/FCe0JFkoFa6vy5GHryNgo2oc9DbMdDdQ4KzRej/iGA34IvOb5zA
	fqjdaxwRXXUC61BO3JFOiQglfbcApVp1dzFhKhj8CBWwcgToSUEjm+z68f0o3KckMl+jHEkk5Kt
	FC7YD24pwax9Uv/CJ9KQITr37LA3HmGHIs74tjUKxUxUaRjXtMxGrjN+TSNDCbi2kbpNlnJsWMc
	FfYMdsXi6C+/mcPmNr4shKMUrLO9UgSzAn59rWi7YKf7U17cRrjzzWymW6hRIX96rRTCpAs/zcv
	1QQDlCkA4LPM4qSpf3IuqpRqOCvRWb2Gvkq9g5SFPL7Grv/5cEQRzlleTU6o4ROQQL1hMcQS2vp
	XFps81cPpo5zJo5w0d4rxTY2TeeWYQtVQlVvP1wUiSYOWKifGTB2FmCfSlid63VX7Z6jR/fCbgy
	zx3GTYfkyS0P1zJHXz8yhSnRY6kqwNoBBC+KWthqeY1foo7b+U7PyfCGqUtz8w+woPeCG10tTsK
	SyjGlOTlBrQ9cGgPkBpaCyBIPyfcMzTIVDFnwEWDy8zjRhp5KHoauPr3cGFH5qE5xr7kyo71jBE
	eTrPa3dRa68pHO1f4f5VRqBI4Tm/peCAfIG0mw2bUxyFH/V4b/fh0+7krOaiL/UgvYBUZ1wjuNs
	h0d89f/YrrL5DfSpPCbEj4fl8DLJKWOhc=
X-Received: by 2002:a05:6512:252a:b0:5c3:5fb0:8519 with SMTP id 2adb3069b0e04-5c386165aaamr1416475e87.27.1796493849162;
        Sat, 05 Dec 2026 10:04:09 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0036cb9f9sm20906591fa.5.2026.12.05.10.04.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 10:04:08 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Stanimir Varbanov <stanimir.k.varbanov@gmail.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	Dan Carpenter <error27@gmail.com>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH] media: venus: core: look up static codec nodes among children only
Date: Sat,  5 Dec 2026 20:03:53 +0200
Message-ID: <20261205180353.1404720-2-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260928-venus-of-node-ref-v1-1-7579fb84445a@ixit.cz>
References: <20260928-venus-of-node-ref-v1-1-7579fb84445a@ixit.cz>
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

On Mon, Sep 28, 2026 at 11:42:39PM +0200, David Heidelberg wrote:
> Use of_get_child_by_name(), which only looks at the direct children,
> where static codec nodes live, and leaves the parent's refcount alone.

Tested on a Xiaomi Mi 9 SE (SDM712, sdm845-venus-v2), on the
sdm670-mainline 7.3.7 tree. Without this patch, a few unload and reload
cycles of venus_core ended in "of_node_release() detected bad
of_node_put() on /soc@0/video-codec@aa00000" and refcount_t warnings.
With it, 15 cycles of unloading and reloading venus_core, venus_dec and
venus_enc, each followed by a hardware H.264 decode, log nothing, and
every decode works.

Tested-by: Andrey Derkach <gabin278@gmail.com> # Xiaomi Mi 9 SE (SDM712)
