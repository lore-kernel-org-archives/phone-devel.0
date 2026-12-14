Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231692;
	b=yycIMTW3AkRK0oc3dAcLsw00OMZvt+NaEFjdgoqEX318NTTgeWexFx0AEQFNYcdWACWS
	 ham8TToL+HX7hz32ER4AMrksLQiFXW94gOoVf+YMdsIr2LPu3zTCgZKAWOf5bxWIiMYRe
	 fjYZHh2OEJOsn6bHjgE3Viv2iPnRCTDip+lsvD6ixisiqPL/m/gRuzPZsczbNMupRCsaK
	 rV2WJJLGA3bvYQ4T9fCOGw8uRlU7Z8k5je2ulgOpD28CYg/lp6MUHZPMzMLGCfDUR1dTC
	 LDggL42ctm/1a+41JkrxlT6XKCeX8xQlLI1upmisd5lICV1QvNmewZBWEXr5F5Hi1jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=05Bvbcw+y79NtsslHci9XO5KRzEnAvAI0p3o/ahuVuY=;
	b=U6CXvV8/p18EmnckWzCXXQi4+SjDaXjR4yGduYblfuaL6ZnppU3l1jTW2Q577gNbW8Cm
	 VLY8a+cLc/v5yU2UjdD1IjguDav7huzIeguQ0GUOLmH+87YHh10nUHg4ZsiPnAXWUrkQB
	 BORu1xDslRm8JkSWI2g3jJLGnuq+SNdIMJOXfOiOFxk65y2TfWsDcsZlr/oGCBQImrrDj
	 sR94CPqoZWxqOl3ptzkmU+1YMYNwE30ACOSFZhPEyrNWD6Wbc3ZmZhdpROPkeaS+HaTEj
	 XdgrJPcPy55XCFSdHBUoM4gARBZUpJPhf8WF7bRwW4XVQqaTjRo9Gt2R9bz6x7KoXjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="yz5dmM/3";
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BB0D606A329
	for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 07:01:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BB0D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yz5dmM/3
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so3116241a12.3
        for <phone-devel@vger.kernel.org>; Sun, 13 Dec 2026 23:01:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797231690; x=1797836490; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=05Bvbcw+y79NtsslHci9XO5KRzEnAvAI0p3o/ahuVuY=;
        b=yz5dmM/3GfjieTaehE0T0pw+upmEi9DDcodCFJgVsF4LmPRW9XPKaleKkp0uCMsc6T
         1sKCPG8Jq07cauEHCMEPljSTcpJ7HHos0HAjDWLbFTeEfmTbzd22pqWaXoUEL1HzeQxJ
         F0zxI8U/H59nEZAVA3bnAfQWBVHa4PHBxhb35Ocr9HGtw3dylRPllmH9sI6DGFIvu2+z
         2LCvSU//RhFrRNVAdRmiQRnv1wKKd+QUmHusghKUBEMd44ATsz1h3KN3ObFlgUXwCe2k
         jD4cRUsQ3ZOyys8njeVVKv0eEK/oPyqECh8GAryMmto78KQYeXWeDOgDic+LERwNClBp
         RQGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797231690; x=1797836490;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=05Bvbcw+y79NtsslHci9XO5KRzEnAvAI0p3o/ahuVuY=;
        b=hSrIplm+i9tfmXN27fPTHh2Dxdb95pgG3Tn5FcOaP4c0LjxI0KIwIJ7MADBlkgHgSf
         0atKBL0kW+7/3Sd3amA2u+2UD5S9Qgf3eukeW0ltFERng+7Jo5fEqbYdFB/mbry0182G
         rC6B9NbofLSUGQ0KdHRkH/6OA+8wiSf5rHztgHkwDR0pSAUCVbeRWLW81efBVAvLEYVl
         CHcpaHDo6/h9pXKRstrTqnkO2K4RmBg3CMWhDZq4ADDE59bd9XPHFSHSLzFCzdN8ROJR
         lX7jJedy9Yehv89FPXZtYkK5hbSq/SKC3SHenmJstwAjQKCuAOaNwbw9qtLbYUlatVjt
         6qVA==
X-Forwarded-Encrypted: i=1; AL+hErFxRwiFdlpH8yAlR5twPPxYzMCISKdJNNYqtX5lfPL8EzRnAn8YpkUGxg4KnGUXb98LruS3NB+Pc0N9xQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFqVaSubLkLaFlQO9GnZWvVxqCqRzRf43T6OTo0XAaCLKaTlsCv
	AB9Mzcw7yL+gyzyB0hpFwcZJLQw18jaeoXgCe26znoyNDaEmH4H7MiSu
X-Gm-Gg: AZFdTZeJp9uvNP4YxkK0H93b3S9/GSF7cZiEl9MW0Jp4a63zkbhFzUondqDz/cS9n6A
	ceDpNj9tKG2EaHg5w7rTvNOogXCwh/gYc+Ynldgtof1tfU0SVsgKRcs2EhMlziVGcJSnGKIqRlq
	N3xnxwlz94jO4zNWyA0C1pyUD68oHThoeTmTRL+hSaT3YN7MEVL+xMeIg+eP447/24QQfKBwZ8i
	bG9aFrPm+nDb9lzis7uyz3t8vuWm34e04rhLkIANT3lUNiNb3K5e2QOOtc7HOBV+L53pRoW8Z0N
	0DXLXLpvqHUbpC+7vPR03eOLDnnCIX68pn41qaL7ovvEpDzwzGjPnPRrWGHNnLdJkl6hv/k802z
	lQq0kgSvpA1/Md4p415hNeCRUdqlcaSQFj3cVnmSn4lyuUar/49i0Bkv82QxstjURRkCoZo/W6O
	e0bLEC/X27sX3/rg/LRfTgBUANriSMBzj4b4jl2hZxmDkI3pNDB9d0g4qTFRI14FEZjWhFZ5hbT
	+yo9egQcOsVgjvHbzv6wEI+4D47YxvrazIng+mvfL6rpb5ch/LLCVAxa4R4J1UYsDxIZFedHeHv
	mnryHcZP+at6SfTpT2ZM3UrV97RTNS2izO30FsYpy969QYLKRNhxQ4ux+r+EEDpmzg==
X-Received: by 2002:a05:6402:cd91:b0:6c4:cc13:7f33 with SMTP id 4fb4d7f45d1cf-6c4cc13814amr1010402a12.24.1797231690543;
        Sun, 13 Dec 2026 23:01:30 -0800 (PST)
Received: from localhost.localdomain ([130.61.107.245])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d97c4sm7467983f8f.29.2026.12.13.23.01.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:01:29 -0800 (PST)
From: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>
To: Alexey Minnekhanov <alexeymin@minlexx.ru>
Cc: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Michael McAllister <me@michaelmcallister.org>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	phone-devel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 1/2] dt-bindings: display: panel: novatek,nt36672a: Add NT36525 CSOT panel
Date: Mon, 14 Dec 2026 10:01:27 +0300
Message-ID: <20261214070127.1263971-1-tadilhusrev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <99a33718-1dab-400e-a920-17c0ddd59f26@minlexx.ru>
References: <20261214-nt36525-v6-1-3f77e955d590@gmail.com> <99a33718-1dab-400e-a920-17c0ddd59f26@minlexx.ru>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/14/26 02:04, Alexey Minnekhanov wrote:
> Isn't it a bit strange to drop "port" from common "required:" section,
> and leave it required only for nt36672a fammily?

It is a little awkward, agreed. The reason is backward compatibility:
the existing binding made "port" required for every panel it describes,
and I didn't want to relax that for the NT36672A-family panels already
here - that would change their schema for no reason.

The NT36525 on the XCover5 has no OF graph: it's only a child node of
the DSI host, whose binding doesn't require an output port, so it can't
carry a "port". Hence the conditional - keep "port" required for the
existing novatek,nt36672a compatibles, don't require it for the new one.

If the maintainers would rather it be uniform, the alternative is to
drop "port" from the common required: list for the whole family and lean
on panel-common / the DSI host binding, at the cost of loosening the
requirement for the existing panels. Happy to go whichever way
Krzysztof / Rob prefer.

Regards,
Adil
