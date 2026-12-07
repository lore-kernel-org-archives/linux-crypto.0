Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671363;
	b=TFPhv4q8DeEXdxM3cpSBdbKvGQYWy0kNo4tqVmSnonQCId/otZzJtIJXSDp0/qBCgwcH
	 NFdI6SEM5ziCeVFMKenXIb9PdCfyzVEyoL2U36cE+uKXdR5Z4DwUHUnm3isOAKlAo0mnw
	 5nQKXxJemEKLB0ZFIIg3xK8Tb5uLmj4LmsRyWOJ69iT7SD7y7g4YtDqQ0GgNbvkMuI0ic
	 Uyxm6Fb7ZrwmAtr3zXFYzJ1oVQBHxxmIjXdn5sR5oFtFcKhDRHDudaYnGfIWnFyz3hq5d
	 VIKzQnJImwbCrmoay2cmzXtcFBI4dkV5NgFWzP2DUsV8CkA2mUdkemIzshN5J9Jw7IA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671363;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=i0Fp1j2ibIKNVOGn/CJ22VZKgGqimo1VE8okoksCD18=;
	b=vX5Hgcw06Ch+i6KAwUD/kTEvb8rr6HbrNwq3EB22kW5popbK9Yt+3d6lVJUGHyaB4/kW
	 tObRF5H/936Hearg2gb2NKHsyWqX8wL12NCGvPGFl6xUZG4X3DBi1T06ukYJHv20XPFCt
	 I+4iEouTnFUbnOerFuzUdrLW7axFo+iP41ryOm0OXmZGGn1RYA9BSti7azToUejllyxLc
	 37FD5yfBA55x6cvV0v5mGL8EmWHj3Rl7ffbSPjisGWtdH4NU9p/1xK0heekw6e1J5O6eC
	 xc3egm1iHtrk/bMMnbWbdWoNBHOoGS/73fqzeeeFjEJN1jkXvBYy38GMdL2/xpTZIUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=QQcpV3B5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6541606A31D;
	Mon,  7 Dec 2026 19:22:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6541606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=QQcpV3B5
ARC-Seal: i=1; a=rsa-sha256; t=1796671354; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=HGiPzBNlNIPNAabzLgvUhAdB9//izsz3tvuPzS0D4eTmdpZ3YZ//9zsMMzX8kUEIzCHAwF+C/rRlaVqgO7qcnkWLIRXjdHbL/1yLycWk/jd1DB4knEB4dSnZNj8IJ4jsDKl2qLRYZLhfbWk1nWgnovIdGefHHJuIH9LW0TOQpW8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796671354; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=i0Fp1j2ibIKNVOGn/CJ22VZKgGqimo1VE8okoksCD18=; 
	b=ZxQ6FmYSLJULJr5mJFrdAgba7xn9vKVkhMwHXkSDtJMK7tBPODk4YFEoz8MHp3I+7gkVOPBca00n02kgB4EENE3GdR3qODRvK1Mqt0Qah8GvtpOSLFYKruFojE9N7CpQqBy2LJiTklseb882EHws7Cy1q37XrjFIc0dZgAy+96M=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=QQcpV3B5Jv2tJZSEECzuAwRzbgR/VhAV+W4jsJbBrpQpQY5B4JbaBijfwHhbYUdw6afRjuLfz4EyrURlj1xAmFaYSXhkTbTKzJVRD4Eb5n69G4ipMHXINgGZCn46k8b68WKDEcEwPeRZgvZQK6lm8P1thb/4YQeCp8HN1mRanw4=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=i0Fp1j2ibIKNVOGn/CJ22VZKgGqimo1VE8okoksCD18=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796671351401701.1692703167306;
	Mon, 7 Dec 2026 11:22:31 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Eric Biggers <ebiggers@kernel.org>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] lib/crypto: Add an Adiantum library
Date: Mon,  7 Dec 2026 11:22:25 -0800
Message-ID: <20261207192225.65501-1-laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207182659.GA1010416@google.com>
References: <20261207182659.GA1010416@google.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External

Hi Eric

On Mon, Dec 07, 2026 at 06:26:59PM +0000, Eric Biggers wrote:
> Thanks for working on this!  Just FYI, it might be a couple weeks before
> I properly take a look at this.

Thanks for letting me know, there is no rush.

> Also, the earlier adiantum changes have already been applied to
> cryptodev rather than libcrypto-next, so before building on top of them
> in libcrypto-next they'll need to reach mainline first.

Yup, ACK on the tree.
One thing though -- this series depends on my earlier adiantum patches.
If you were referring to those, I didn't see them in the cryptodev tree.
Use the chacha library:
https://lore.kernel.org/all/20261202172336.GA338490@google.com/
Consolidation of xchacha init:
https://lore.kernel.org/all/20261204063426.GA2137@sol/

Thanks
Laveesh
