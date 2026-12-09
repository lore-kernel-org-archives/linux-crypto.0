Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796846718;
	b=1DmmGIb+LPbQUX6Zxtf8b3DIjN+j5n/jENJy73ebP5Y7h3NBNerXK50n2pBrpbUANGtt
	 VC1Yj2HlLhKt2PCoi5HRcw1gnUfIET0O8VuzAcvQb/0zkIcwoXj09Fupw/uaP5vy+UW92
	 XcYj2/R2Ek406FnulD+ZuPwknVngaCio+QBseo0+5D31M6bLuPAW2xHc83zxaX1lC2/4j
	 SB10eRzcHzTERKfkmSJGou+OkB4TV6NPI7pxmWbTVqm+u+gtYBkWM4LiHAFhKn4W00HvN
	 flKtCnhBE/WLDQ4Cmu2YH4a1jNTHYvoyCeaUV0lzaBs51D/9QfkUCvbUeelQv6ZSujA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LCYkQWN2QeFVXSqecv6GegpT+6JDCaaUYQ9Dv5bzdkU=;
	b=0wjYc3YBmhPSEfWcst12LpCXjJfz6wzGDbPucgpVjOyoNxXsXAw9aVyKyX5j+qcAZl/I
	 6crfDvKJLABT1K/bqqvJjWXhfCDZp1MLkN9lAqwDT2bE6x60BSOYuGdvsF3YBPdR3lxj3
	 KcVTUV/RpHdeFF3FXfkWEEX2Nqrdkv0MWQggozp32plu54PMNNWDIcbhEqce/BFXzzUZA
	 4ZFhfvFJ6jk52tolC/FfiBhPRvivXT0yVz41BG3bnTHb7YR+DawHEzXP17KFMqRkULcIY
	 sED9Ye/xeSg3qVyojyZfnkKyHBeKMQWWprGEKYoR8YFydj2REiRb5XArJgkQG/4vzKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bolyki.eu;
	spf=pass smtp.mailfrom=bolyki.eu;
	dkim=pass header.d=bolyki.eu header.i=@bolyki.eu header.a=rsa-sha256 header.s=google header.b=TuNi1QoI;
	arc=fail smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05E26606A325
	for <linux-crypto@vger.kernel.org>; Wed,  9 Dec 2026 20:05:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05E26606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bolyki.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bolyki.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bolyki.eu header.i=@bolyki.eu header.a=rsa-sha256 header.s=google header.b=TuNi1QoI
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b595601695so12087097b3.3
        for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 12:05:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796846717; cv=none;
        d=google.com; s=arc-20260327;
        b=YWomxr2uYkD/rg9uKZ5b9/No1vKa3GTlz5tR4lpRIB6vJcsWp05/gYFmfH3IO7P7le
         eVwGSGVxCjXX81FEsAAaP9PIywxrcqGaF4BI47Yiv+IaoBs7LFmP7sQVLQQEWjHD+bCM
         wzMZ6BgU5TMddNY8O6S91xFMGYC8Vf02IjJhLUVdennzRHz9Kk6Ig9/iIhVrEbYkN8YX
         wMrzL9FtrGykDg9IokIKZ8n3K+s3Q1mzb2jnZk52Ys8wZyryEjSL7HgUw4poqjDdieJV
         VsycdbwsoZTAaKWbWYXgwbJ2cvviycP4EQu0qI3jU4J4Py5jRa3l2gImVyOhSV1uazaD
         q62A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date
         :mime-version:references:in-reply-to:from:dkim-signature;
        bh=LCYkQWN2QeFVXSqecv6GegpT+6JDCaaUYQ9Dv5bzdkU=;
        fh=EnPr1YbYVggmr4gBLsOEkAP6+R7ygeCSOsr13LnaGQI=;
        b=Di464OIFwDyID2dTv59Bnp/zU1yLSwehXOib4dRjNgGdbTQ1/KKCujLBfUMumVUGSo
         vtn57aV5OR19Y4UQ22sHJtNT5FuEl4MdPUrERXVNlZyKb14n0+O1XoHdExdfVOWFhh1I
         /P/V8X4CCwgubpGQdjC3pdJioQjSP4SgqwOvjvd3xUT4CRQ9oqT8kBbG0UCN+U3Qsu24
         EWDjp9ngAjQsOp107k0Yojrua/H5SKSJ68T/Ac98PjWeJlrzBzdt4mfEB0hrsCOwt1UL
         XTFE7AFSdn0eVRz/MzySzyWuRO9WaiFydxIx/5LcE5yFhI15ty+SKaITQj+S2EMa+rGG
         fSvQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bolyki.eu; s=google; t=1796846717; x=1797451517; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LCYkQWN2QeFVXSqecv6GegpT+6JDCaaUYQ9Dv5bzdkU=;
        b=TuNi1QoIfFr7yoE6YBdHT+Roy5X6P0tyR8WopdA3tdqMdU6feYOylm7zvMKEKevBg0
         G1r+I/yeuT8gQja4qFsPoqjNLMdUyeymBUMucNXKcSCE9SFWoXlP5hD98XFE9uHkbHV5
         e8vTibaPj03vsp4bjDwNaGax2cGtFSfjGuRbWDTPCJ+Hz2Z9o3yeEQTyDE1c5GKHYzzo
         J0BHSwmJym/+Tuv48FzVf4aDTtLoGWRnOiH9RrFeqLOLL/tK7SjmwqW+zzjORHVnigb0
         HapZ108NSgYO3i85i/qV+ievUi1dPvkYgtGXd1ef47HQwO+GSrHPikrqJyM4/QBtRHpG
         G5mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796846717; x=1797451517;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LCYkQWN2QeFVXSqecv6GegpT+6JDCaaUYQ9Dv5bzdkU=;
        b=prCHJSI9lveIogtDejzyW4RZbrJ/ALEQkZFKPjPCAz0UMqt9RXiqu4g0mfy9czUFOp
         K8JW1oSGwzi1ICjYAqLh7f8e6cRmLTbiITFwCxuid0EKSamdRl2f2OhwbLoEeLHRznjX
         a5odmup2xGQPXhQKgY+JgQZeXUH2p7LtmJaof/q38IlapOFCHz5JD8Ij8omj9i99xblj
         kyi4tHdgXEhqeAnaklCATObec4SJ1Si71H2A+59DSjFqDwLduIF7KsdmVt+jl4iIS763
         A4+fB+kBbQJASRSq2+6H49+umWRMos34ngMunXXX7ZK7x6L9SGvHYaN+yIQLdY8Amd59
         63/Q==
X-Forwarded-Encrypted: i=1; AL+hErGR1b9toJlUH0PKRetvoM6RiFbDPA7WC5R4s97NrMRc9dYU2OV2UGdR33JnfqV5GFTLfRIzsXzpxfVVBLA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/m8yH0OK1RYqvprzD2TckW+gKwD4blbRcJh7dDMUV0htAWwYQL
	rMuNp1tXnLja9P6QDEvlGk6UeB3XdXP5eLYyBNe74puBQy1sZDluMTFLVxwsBH+z9sDZopuSWXW
	h61jQmouxBPbTF37XJ4vI8j8YyJA2Bk1RJzgifKsxGr8=
X-Gm-Gg: AZFdTZfVG6qe5amXbzpeTqiSz9nDQoDf3p5lgSrJrgwy+wxQanKDJiPNnpH0HuR0HhB
	Xctvwo17UsEn4HY9w9+cA0Iy3DI90P6ozxhBWW6vxUIDJTD1D1GGk6YM7UhNuQlgWuNbKRZWVlO
	JRveyVDYJCJXLzjDcnzOgjBgq2M6OF/Ra5iG3rprllZW+M/oHTAnjZTm0SO7/oz859m4QcUOAHJ
	Jl9znhv0c1gbfv2IFPmWqSuPKiUUCE9/zXyc7LQ1ZdKae9N/yYGcVYLhdGYUN2H6L5eBT79QPBN
	ob7Qieacr6H0t5l6Ys+ZEScgETTGXr+8oNKUStVsq1pKjXEOiecMhPKytZzneMduax2BhgCYOtB
	RWYG4eSL7c5UhIFwKVV283EfGaezkZy4xzMWS9z1OqzVR6GK9E3qTQ6MSVCEheKcYBCGxw1fdZS
	mJgwK4rIaWqGVNqnFaCetnw2oPtEc7RuCI862RZQ==
X-Received: by 2002:a05:690c:288:b0:8b5:5da1:618e with SMTP id
 00721157ae682-8b735a95d41mr14553707b3.30.1796846716752; Wed, 09 Dec 2026
 12:05:16 -0800 (PST)
Received: from 726680399651 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 9 Dec 2026 12:05:15 -0800
From: =?UTF-8?Q?Gy=C3=B6rgy_Bolyki?= <bolyki@bolyki.eu>
In-Reply-To: <20261209111108.136545-1-ampr.mhd@gmail.com>
References: <20261106200423.37769-1-ampr.mhd@gmail.com> <20261209111108.136545-1-ampr.mhd@gmail.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 9 Dec 2026 12:05:15 -0800
X-Gm-Features: Aa3M54pa8EvnNUPZa-in3KO1Bhti9Pg7DwHpDIpKpGgIToPZ6mK_T5LCsGUZLzk
Message-ID: <CADaX-_aM_ExC6WH_0qvhet_W0jKn_4zO2mrP=BPOeMCxYB=jXA@mail.gmail.com>
Subject: Re: [PATCH v2] pkcs7: Return -EOPNOTSUPP for data-taking algorithms
 in pkcs7_get_digest()
To: ampr.mhd@gmail.com
Cc: dhowells@redhat.com, linux-integrity@vger.kernel.org, 
	keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Muhammad,

Thanks for reproducing it independently. Agreed on attribution: your
v2 found the
digest handling problem, my report covered the stack overflow it causes in
ima_eventdigest_init_common(). Reported-by for both of us on the final
fix is fine
by me, and I'm happy to test whichever version David picks.

Gy=C3=B6rgy
