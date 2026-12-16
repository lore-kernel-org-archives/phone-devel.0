Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430119;
	b=1pkiecEzfRbDD71tuZe6Th92ny76kIK7QuSZvHW+UTdPnTTUDo4pd0j/+XepYFdg65Vb
	 9s1+2BWpDcpi1hKcGYvqg7vls+rNEYoBIncezAOuJ4DuYOtJrOFc6xtgpHMNHGwl2WSFN
	 ipkFoD9eNLv5knEVqFbJ9gcY8kXdK81KTNByWmEkxW8Ql55RoQyCtNA5TwUKncgFfh12H
	 DT4E26GtFIVCKX6UA5SV+HXBgAd0cQ+egW5c6/Bz55CFzeMIy0ua9F5JQ+T+FYycL0Qo5
	 s/5YP2lezrx23SXMRuEh4s6yvvy7Jz9YotVAblNPaBc58dheyGalnXCu3RSi7vAgBmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qCdanTa8mJTp74BGHh3U42vPyc5iNX3ziA10aEK987M=;
	b=uJM+x4OHGu9uxl8LhYRRXU8WrCewUUjwMPyyIyEMKTZOeXLCC7wwC9d/ErUZNRtn9sBj
	 wINT/wBlYagrY210s0dNohJMdP0zELFqoQnT9AVI23eKnsdIj3e6E6Ki91eqRBioOyI9L
	 K/ZbksltftUKGO61yUWx9v+4eL1/DXOSmQinTSYFWP3YFRQ/RtHOUqId8TG+Z/ve5Edjs
	 //LvVwa0qnwJaPdQcX54eBca1W3cHXN+GPLYse3wenEa6vPlYbfjuo7onlaHM6MAi98d0
	 M74kC47sItVNEFhA+ttCTcIBr6s4Hag37bYMtBZPVp7yEgLUbsuqmxGrqFQW0Ed9J0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fqQ6FzZu;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82462606A321
	for <phone-devel@vger.kernel.org>; Wed, 16 Dec 2026 14:08:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82462606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fqQ6FzZu
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b5f0fe6f68so416545a91.2
        for <phone-devel@vger.kernel.org>; Wed, 16 Dec 2026 06:08:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797430119; x=1798034919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qCdanTa8mJTp74BGHh3U42vPyc5iNX3ziA10aEK987M=;
        b=fqQ6FzZuw4K3cOTYQaKw+2wteOrqie0Rr6Lodfvk3MbELPkNzQKrxRjUbUz2XQ3258
         GksLE1cEGl/Mj5DvO4en67pA6Ust61TchBZp40uZKnspwHCiHhg3PlMQ5xHEiVtSNnch
         bXAgnPIqDboAvFZkeKAjxp9vn47PN9OrCLDJ/hXWJunWlEPmP+LJKRsUG78XinbJ34cx
         tAyxqKerdE7jXN7BpD+MhWZVsLe/Skw7ga5srKfDuZFINiqeUrcFx4XaDh7K7Zo16LCT
         lwHcjk0DNB4puAYv7ZQUAamwd2AFGxykcegpBDNHB4XbmJyj8FT6aHkRN/yU9pk6cPao
         USlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430119; x=1798034919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qCdanTa8mJTp74BGHh3U42vPyc5iNX3ziA10aEK987M=;
        b=zMWyR+WHs4nVgFQgtzh0k1dH6XBGP1hzSuu3GqXe3kiORqa5Jx3GHxV812o3ZLOOrc
         IzlYUhPzSVND1J72c5me058zYYHcV+lzt5q6DJG8ZOlZ25HHTIH5i9rIXL+fMfrX9UfA
         guwpAO+DWx+a5iSYLNQfdTOga50MGLk+fO2g1t05EusMHEVk/rnIITfxcBpSvwJCXvN7
         tF2euZVl5GBwUHYSrMjIwLnpCbUHzyZAC/U7KpuQLIuNycf6T7YRWfEF3XrGSnvu0X7d
         T1ooRlPnAL5FQ0Fy+E13+hJprk7HGUDECFXDNrr8lbaOzL3qrvHGqvLKlPdtLb28oTm2
         Tk5w==
X-Forwarded-Encrypted: i=1; AL+hErHqyIoE7SZyYkb8oaZx3EctkkKN5CXFkO7SHR2lwvvZKdseOogwpiZrjKAGf6FXqum5nnG+WteyjkaUkA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGdw4BjA3GUHKj+sX1wP8Qe9gBmDhRYWtZwQLWgxk0x25fMOYf+
	VD+qmg5WXWoPKs+uwZtomkUBqoR9dxDj91d9AOmR+0Fn7cxNnYW3T8tF
X-Gm-Gg: AZFdTZdAamem6igFubAT0NpSDizPEYJCStY/N+8Wg5QFaExftvvI+pQfBYQeIzP4chM
	l4Q4uNrjFBB1b5JfwR9Y6cTVvqp1Inn4Ew/w0t36uIhwX7Xtpru1f8p7dXxn/Gj2IpEpruUxkQZ
	5CsDz2w8WrdjGqIyh6CCOb1CIERI85hNQM1rEOboX2+tF3UD/3O3NE5mNsLX5CNU5+Jd2b6lU58
	sa1dxFZ9f1SJ6aWRQoL7mRhb8toHTzsg6JzLXUOB2R8HQrgqobs6EbcNvC8tttqYqMESwlZW3fw
	Y1pUov8vp/q/4CqHJE7uSWD4hqd192cJiBmuK7xn0jiAf1YmYwwUmvW2skFMhWzrB1dFL0oywTo
	UBE91P/V+lkB4mDvrgF2Aa1xMOLxcKzch8GL7dwyFhNXwoWEsMNfAsA9/bNhHlkfu9cHKnGzzo0
	sI/CURmajq+zLHTp5Z649v5y3+Sv+WhwY9RNoQ4eHb2lOhhChvNZELrzMQF6EdCHTLKu8WWnPVk
	f98fn066SYFoEMv+iH9Vj/Ncs+9YObrFunvFA7r/y0xMsAzXDv2AUBsMdVirpp8QExwBYds2w0J
	UkOi6aeYCUMB8wcUrC8vQHNEGkEWlXMZm10rJum/SVDbtTKZBPV/QQ==
X-Received: by 2002:a17:90b:35cb:b0:3b4:9d6:5be1 with SMTP id 98e67ed59e1d1-3b9461c6e2amr4669072a91.4.1797430118773;
        Wed, 16 Dec 2026 06:08:38 -0800 (PST)
Received: from localhost.localdomain ([240e:36d:b0b:7850::a60])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef797055f3sm5324638b3a.16.2026.12.16.06.08.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:08:38 -0800 (PST)
From: Jianfeng Liu <liujianfeng1994@gmail.com>
To: git@fhannenheim.net
Cc: andersson@kernel.org,
	casey.connolly@linaro.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	drgitx@gmail.com,
	jf.bobier@gmail.com,
	konradybcio@kernel.org,
	krzk+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org,
	robh@kernel.org
Subject: Re: [PATCH RESEND v6 2/3] arm64: dts: qcom: Add sm8250-oneplus-common.dtsi
Date: Wed, 16 Dec 2026 22:08:29 +0800
Message-ID: <20261216140829.3579858-1-liujianfeng1994@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207-kebab_dts-v6-2-94aecc0b5bc5@fhannenheim.net>
References: <20261207-kebab_dts-v6-2-94aecc0b5bc5@fhannenheim.net>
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

Hi Frieder,

> +			clocks = <&dispcc DISP_CC_MDSS_AHB_CLK>,

I hit an intermittent boot hang on a OnePlus 8T (kebab) running
Armbian's 7.3.8 kernel. The image combines this framebuffer node
with native MSM DSI support. Armbian carries a port of Caleb
Connolly's out-of-tree Samsung AMB655X panel driver from the
June 2024 OnePlus 8T series on dri-devel [1].

The hung-task stacks suggest a deadlock. While preparing a display
clock, simpledrm held the clock prepare mutex and waited in runtime
resume via clk_pm_runtime_get(). At the same time, the MDSS runtime
suspend worker was waiting for that mutex in clk_unprepare(). On
some successful boots, msm registered first and simpledrm registered
later, leaving both DRM cards present after boot.

I rebuilt and flashed an image with the clocks and MDSS_GDSC
power-domains properties removed from /chosen/framebuffer-0. The
image booted with the native display driver enabled and exposed one
DRM card.

The framebuffer's clock list includes the DSI pixel and byte
clocks. Those references let simpledrm prepare clocks in the same
display pipeline that msm is trying to runtime-suspend. Could we
omit the framebuffer's clocks property in this series if scanout
survives unused-clock cleanup with only the firmware framebuffer?
If that setup needs the clocks, could the follow-up that enables
the native DSI panel also drop the framebuffer clock references?

The upstream Elish and Samsung SM8250 device trees omit clocks and
power-domains from their simple-framebuffer nodes [2][3]. The Sony
Xperia Edo device tree carries the same clock list and documents why
it needs it to survive unused-clock cleanup without a panel driver
[4].

The cover letter mentions follow-up series for additional hardware.
Are there plans to pick up Caleb's AMB655X panel series again and
enable the Adreno 650 GPU on kebab? Armbian also carries the board
DT changes to enable the GPU.

Thanks,
Jianfeng

[1] https://marc.info/?l=dri-devel&m=171977260119406&w=2
[2] https://github.com/torvalds/linux/blob/v7.3/arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi#L43-L50
[3] https://github.com/torvalds/linux/blob/v7.3/arch/arm64/boot/dts/qcom/sm8250-samsung-common.dtsi#L15-L22
[4] https://github.com/torvalds/linux/blob/v7.3/arch/arm64/boot/dts/qcom/sm8250-sony-xperia-edo.dtsi#L39-L52
