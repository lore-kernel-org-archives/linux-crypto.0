Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796143018;
	b=LYQ6246dN7vDRngxo5YxQ6P4GNFe4tua/aV5rk9mezg2jy64YjRgcmMvVyOYOLhSUT+4
	 i8z7Gn+uscEpTrZZdgwODsue1uc2xDdvL9t1u/1ImLpZmHANxbJFYSzZgof3s/oaHPSfB
	 xXfohBUNaFIBHqCpFidXiFUzwQXm5/fw7MHakQWLsxCScKUkxLt/nLbXxVK72bbKQUGIf
	 5+s52L/0VI0QUP772BCzHSOCcmWSruQoo74OcAk0I5N4rZ9Qg6KreNWxk+KauUQKuOVUZ
	 a0k2g6ca2YaUG1YPTgczUddWIpdFSaAeLjh4ojT+YuO9/zNoTtPRWGN9AMRsPIy6FnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=46JlvAC0ZAluRFmIP1lMVPkanTuYrLQ1YtYXRdUHhvg=;
	b=graY5Z5VvxvGoC0RygYorwvCqgtngdBgDjkuj1d3IFzCv9UFTXopE831FzEy7HlxldXV
	 srets/65cC32d/OyzUosyVjb2/5MJAv21ewVhE6h3M6UPsjDfu4Sdq11ATRNJfiuZUCnh
	 aqDXfwooyMaa+af/GR8ifUwXV0p0MaZCmFhpxm5UKzxH5xOyF+r3Rf99lrUeDefKYdbyD
	 TIjRdinigmiHpGoYtmlKinXbBAYcGC88iChQjw7bGQatohBr4XLGgSz9pgFWqnDmu8W/1
	 hAUbuoj5bBrRkDUTcQiOHYOalLfJs4mYOIJjJOdGShx7kNKuqkoY82ecFNRnM3WHA4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=WwJjXHUl;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B29C4606A31A
	for <linux-crypto@vger.kernel.org>; Tue,  1 Dec 2026 16:36:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B29C4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=WwJjXHUl
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4aa5833c263so11548113f8f.2
        for <linux-crypto@vger.kernel.org>; Tue, 01 Dec 2026 08:36:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796143016; x=1796747816; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=46JlvAC0ZAluRFmIP1lMVPkanTuYrLQ1YtYXRdUHhvg=;
        b=WwJjXHUlaY6RZckpsRkaT1A7TMmI4NWBuIykMoqy7PQh6Bz1lTF8y/HLHZBUSNd81f
         peRa59sdcgHrmTzyuicGqP4B6euTLHHGkVHfTlcpkbWXnpCFjtEwPOFfNnHK6WQgeVQQ
         obIOjQf8qi4J+GmpJucWig2WwM33syLN4UfIhT2iiHma0X2sT6lTZF7wZpPb85KD8Fz5
         NbVCrnnJyva0Wpp60TklCvUeZ+E7Bs3Bmz/hxIwUUOZuSe2McCdXVmQFiw1Awnn58JWc
         j1DAegCa16EEQz1JKnJiN/5y22p3B668CjWonzdY3qpxA7RiXzzxjbhqTAkWc4ZSPG4Q
         kmTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143016; x=1796747816;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=46JlvAC0ZAluRFmIP1lMVPkanTuYrLQ1YtYXRdUHhvg=;
        b=Vs9ZyzIgExiDHd5ZncrejO/9IqBI3NOpXPxNnQvgAjXG+WXWPEccWTpUOieyI8CpMv
         r6UBrw1Pv/1jkefn+d3d5eRY9lzkpSjx1vqJH/fBOZ5wVD9u1b548PgKHfAxOzD6nNN3
         5UMcjYWarqBJumlMK4ir+9wpyRYzJrbBLnS6Jf4nT7xk+qSOAo+0mPlouIlecZnVSYDv
         rmx1lr4cgEd+3KNY9HEoAxD3H2FOcUp8vvVR12rMhQtbVHsNBP0lnDLlAr/7oTPN0F3h
         CBU9vD7egoM4yC3VEHeUWCZx1qhU1++A/S521eNu7eAuxIoT/z/dMloVAOEjSoiC0OwC
         vWWg==
X-Forwarded-Encrypted: i=1; AL+hErG61LUVUXwKi8puJk/XbbfSU17dbMm4zEI+oIQ4gHRZbwl4Xfy9b7/1YXIG+/qNPWXO8Zd+rmqajJeD/6w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/YeaE0RBfZsb81XBTfOAoLiEw1UmXQwUb4YIY0R/l7P4fOaGVG
	YJkDdIJVhWMutNwqiTN1UeVbfph8LXmdMq8Uw/7llGKwsXacwB9H0Jk1ILWEUQ78I2E=
X-Gm-Gg: AZFdTZfNkvmM4UCORnPRDPyBCDDb3VgppymVhGInMAxQW9j7LIsf6+uMdoC8RDlHlLP
	ZFgsKShUOwyUMZ4q+tGwv9l3QWyipl3LCozCkJgyE1LJaPM//TA8iUfopDup289Sb3khm1D3SIB
	SzwDzdBFOuJ9S+g0KkHKk01YZRYcdSEzkeOxW/Shtq+sPwPxdX7GGDp+cAXCCtkhaNeMjW4al7n
	f7zkIqV9/CkuD3ku/3d2Q4lijZAsJpwEMXifVEK0tXIDVbZS6ajEEKgX5iOJshuBibhWGjb5C8g
	CgSNRsyBFBOX94fD9shpTTrse9qaoxHy2rhlkpINd6OjiL2bp8fFIbW2OJIeoLvM05YSzbDMUno
	2KEerz4QkV4zoBA1g1PLEgWjN/to4FIomDvTsVk7jw+bj6AAwAQ8TG2LbX6lpMP2IvnBxDfoI3S
	glBhKFCHuR9fFU/o/U32ezDmA6RAn+/IWq+IvKj+6vU5ca5vGX+1bncExiGVHIxDjhyxbbwrgCG
	mVGfbv3Zxn9GA0VRzEnKvw7vm1qreK12H3JP+VVetw6rd36W5c+oAtZA9rFYirgh73l13lnTJVx
	90IV4pfAaFf09eazO7sd1Se0NpB36gbnd1VQmkI=
X-Received: by 2002:a05:6000:26cb:b0:4ac:f59:60de with SMTP id ffacd0b85a97d-4ac0f596109mr82673380f8f.18.1796143015949;
        Tue, 01 Dec 2026 08:36:55 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf680fsm82348869f8f.14.2026.12.01.08.36.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:36:55 -0800 (PST)
Date: Tue, 1 Dec 2026 19:36:51 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: David Howells <dhowells@redhat.com>, Lukas Wunner <lukas@wunner.de>,
	Ignat Korchagin <ignat@linux.win>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	David Woodhouse <dwmw2@infradead.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	Karthik Bhargavan <karthik@pereq.eu>,
	=?iso-8859-1?Q?Cl=E9ment?= Blaudeau <clement@cryspen.com>,
	keyrings@vger.kernel.org, linux-crypto@vger.kernel.org
Subject: Re: [PATCH 4/5] pkcs7: Reset the signer identifier fields and check
 them
Message-ID: <aw73owig1ADRB_iF@stanley.mountain>
References: <20261201-pkcs7-v1-0-ace9edcd1a53@pereq.eu>
 <20261201-pkcs7-v1-4-ace9edcd1a53@pereq.eu>
 <aw71FjQrrlN-NhrD@kernel.org>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw71FjQrrlN-NhrD@kernel.org>

On Tue, Dec 01, 2026 at 06:25:58PM +0200, Jarkko Sakkinen wrote:
> On Tue, Dec 01, 2026 at 11:22:30AM +0300, Dan Carpenter wrote:
> > This bug isn't very serious.
> 
> Why I need to think about this?
> 

It's the same as patch 3.  You shouldn't re-use garbage data left
from the previous call even though the result ends up being the same
either way.

regards,
dan carpenter

