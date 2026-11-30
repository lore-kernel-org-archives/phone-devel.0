Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056033;
	b=5PX5sCrhX2wXQnzQbuRO/hsWfWrWRByl0p/b6zArYSjMspzfb8vXTk75N9nu8+NEDrid
	 XoJFUWPi2UzslcxGdMAFvu0YOEKYgTy0TVGdl7Lfj3+UjU704JdEXH8Z+sD3f2FislqOU
	 qAYIAeUup8vqrcEbYzzY/o20s5ILVvFhmKBv70NNEXnRZd69LZayKVSCWgCHTJnfBU4Wa
	 U0ZLHMjN0v2F3HGvUkSl1Kpr6r3XmdNQBeQKQ/NL+9L1Muf4ZZGL3ePayZfg+vjt6339p
	 455F3B/J40fSXRUAlIDXS/ekjv58A8tk7/RCp6EhSNbo2GrN3c3KnXqOe3TdeKAtppw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9n9xW+OUl6Vplkd2T5WbzFUPf9QPwP4jREz2h1xomgo=;
	b=Tu/mAUtRViwrNJZZ/y7Zvz7u9jct6+RqyoW1CW8i1U7vfG22HNn/9jcj1XRaedJvOS01
	 FZCHeuzDV90MZc4raM585YwDlnxJ6T15EQNaDWZfDG60+L5auyzN0wiHFSE0La28qMhq/
	 jMBix3l79shUb1fNjN3GeNnEmo2CndC5/oqwTYPbY5CC4ZomcYzBNYaBUA8c/IfdHQ/rK
	 ZimsbvaZKiLtdG+UOS33eK61ACK7IwwdM00lssJmTe/SDvJ/KnoBCLAjFxmjD1QvjNZ6i
	 Bu2WB9BZ52LVbaL3Q9znvzpVsE/5kCoM3HT/shUYbVRWuC7uh/ULNSkE6qtdhO5UIKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XgUA9ug+;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42288606A327
	for <phone-devel@vger.kernel.org>; Mon, 30 Nov 2026 16:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42288606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XgUA9ug+
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3adfed9a887so98322441fa.3
        for <phone-devel@vger.kernel.org>; Mon, 30 Nov 2026 08:27:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796056031; x=1796660831; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9n9xW+OUl6Vplkd2T5WbzFUPf9QPwP4jREz2h1xomgo=;
        b=XgUA9ug+Oebn1BWTwrJKf/t1tAD+C97yIUEIMKB9LPV5iGvwnbSdSLmyMAa4QoSsr8
         TJv9VuHWdGuAft5rl3S+aZ7EJRlSYuNbmtjKBTcGQyZ16/zsMnNvhML0EQ2/28iK3Cdb
         KGe/iK2A6SXQETWtNvOYlL5GRH9dgIPhg9BL12krGQ34RlTbg8cYaXfT29Exqrtc5Aj+
         XH3IDdlTX9ZRZ1F68KrulI+jWKVB8K8RaFOp5XMtfXQs1F/vpvw2RuHanw9oKQXrwzb7
         qWnKk7Hp38QUJDDyt3xu2AbGzUNJ1or4SUMhh5Rq40sIROhOsLzkO7zyDhjHJHFUZ10c
         yymg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056031; x=1796660831;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9n9xW+OUl6Vplkd2T5WbzFUPf9QPwP4jREz2h1xomgo=;
        b=1cqoS5ncXl+X/NSB/ppzg9NWUVoKIeY38I25BOdbfR1GtabEYgYZXUUXVfJyevnmH6
         QiBvt8GSzUTA0E7B1HRE90gIjowX7EHArEoBIYAW8PyxIBWnhWsdhoNRc0n9Li6nRfpk
         XzXwRVP8FjU8Gz1youyGBkyNHrJLY7aiDR7+qm13gP6+Kzu5v4nj9XnFWqt9Is/ZBiUq
         Ttn2o4j1eAT4vx0lf0m2M6X+dOeCUDPf/vAoPCAsJGXzusyGQQoldymtG+Se9v/3L5vI
         av/oEj+rBir29Onkdo3J1uhtlcD+WG+/lsNfV7Y3WYqH3T6iMFhJKTg4XQOHRL1LeDHE
         i3LA==
X-Forwarded-Encrypted: i=1; AL+hErG8hInvIq/1n85AFC9ZHOPGs1IXaD4yN+rzlrnIx7cd2Up0ErZjfRNG/0UzP13F16QnItxn4ajouiqixA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+ufsxrDHOd/x0PMO30h5UufqB9SBKw/cQnM50qQnP8O9y5j7/B
	QyrbD7/74ebMoCueqE+eSurwwa+39zeCBOkj2tWzAlMpHxmXq2NIQQ5R
X-Gm-Gg: AZFdTZegN3u9tLVKxtgzGDY38+ZSyen4EWhDVUPnfgTkh9rT83PCVDgODhGTwAvAhVR
	dUdJ/Ng26aD5hZVoN2j+O6SKaeR2XXUP/eM/R/DWHISRVJk+ifb/5gQemB0SQXcEi8hmfxwpbmb
	Rtf+ICVpu4p4f0+LOhWXO29MADdTSreBnigHK5ZC1vxWjDg2jFVKUw9IWsFfTMRoN7LKtcy8yhE
	pastndX0x/KPnSzqqE2SPO36MTgqERpW+YGOLGgK83MEd6YBjyKjJwXAS8lUKuT1CBTe5LbXfzt
	CCS5MbRVJ8INOnA0fQdgCAhEsnk71yiquUb7HzIiHbrInyctURtXuDrMtUi+SXggCXqUZs6SyKT
	bNwPq47H8JQEuLEqsZk7woOmX6JLicIFP3Lkje4MPZYnmIPBSCoeiz7tugWu20bsyWPYkpJDaNB
	2HZ4Sp/LAUtevJZRnu+Kj9oig6N7CEHeda0I1Uk1zhXyKKxG8w4ufFOkYRjw4JZLb2f5WQ51EKy
	7ibAstYprj+N3d3O7WXXiGW+46KVOOJqf1l9w8BY4R8iLCRKRfH/wJewYM+Qnz4oKbo7dXPdug5
	8EZvUxkoJB2miK4MVLxxmMJNkfiD5dqUdw6ocP/GzbXj4lu84ULl5TiPBZYunPKPgF9EW8E7uPj
	LU5+xdUXlFP3NObkVS0W3oEXyP1L0b7c8U8XSuvp6JMLgXzuiPD/B30trZhNpK1d/Rhl1T54FJW
	Gt3qnFCvdM4KNPblLkFpX6WAC6F+AyWyM=
X-Received: by 2002:a05:651c:a1ab:b0:3ab:2a19:8624 with SMTP id 38308e7fff4ca-3ae7f9b1f9emr83820031fa.5.1796056031334;
        Mon, 30 Nov 2026 08:27:11 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ae8050fdeasm90175201fa.15.2026.11.30.08.27.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:27:11 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Fenglin Wu <fenglin.wu@oss.qualcomm.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
	Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
	Casey Connolly <casey@connolly.tech>,
	linux-arm-msm@vger.kernel.org,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH v8 3/9] Input: qcom-pmi8998-haptics - Add Qualcomm PMI8998 haptics driver
Date: Mon, 30 Nov 2026 18:26:56 +0200
Message-ID: <20261130162656.1178045-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130161634.1162156-1-gabin278@gmail.com>
References: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz> <20261130-qcom-pmi8998-haptics-v8-3-a64ecd72d3bb@ixit.cz> <20261130152157.1120287-1-gabin278@gmail.com> <527f2976-fdd2-41bd-8fa1-f6f155520d51@ixit.cz> <20261130161634.1162156-1-gabin278@gmail.com>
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

Same on a second PM660 (Xiaomi Mi 9 SE, stock Android kernel). The
vendor driver sets this register to 1 (800 mA). Writing 2 reads back
0, writing 3 reads back 1.
