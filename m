Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933245;
	b=kYvbO0zeWX8o8qoEE0wh/n5caITjQBl/sAA3VtrmejwfcmBKQWfPoRenegwjDu7qosoc
	 B1jrf8htQFNvSNFjXOW4XgqO1cISgVXp+IVvXjSE7xAvn8U6xkbx55MWMu/jkOLI1YKep
	 p+idqCnW6fH3zHnblC8j+NWZhQuTl0ESAwM2uXcY++vnbhe+FR0lNhAsHoVPfW0L5uabu
	 2TlKfbdwu1ILr4wfhMf2VMmI4rcm4SIZmPS8vJ9kgbnGxa9ivV0tRhKa1Le8NccNd9sl0
	 nAz2dQ/iGL2vaTv2qUYYOlnpUGDGg73AlN7zxoRprUxTm9ZSQDu6LgCU5gN/BnXTLTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933245;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+8o2DuO7lxWtvhD5zdW7estioKW9VYZ/v7auBYzFrJM=;
	b=NY5tZcASrtV7c5Y0JIX8ZENTmR/oVRSGM2TbXwQs48khpR8eQDKiuqpD9FDcYjtBLREA
	 7XrtaWuyhnt6Pqkc2wpXcvSlhEFPpJSmC7vj6D9x8x4PJUfLeXawV/vDx67wBeHPOMxcW
	 5O0yinsgOpVuW8g7SY9/sTS5QvqsOPSuBljmgqXvTUX+E9hu3Kp2Haev3SsABkPUTJrps
	 jFtVu0r/QQu1j11z6UKY7fcVdxBUTMSYZfdp+9ptlN6wsizJNjhhD9AnU6HeL++EmFmo7
	 suvOe8wsZmRxONR6puqo0z5wCVfAiiMyk7XdW2umBAebjKG2jAxkHgGy5nWkLwIOShA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zh2UoCqU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5955606A681;
	Thu, 10 Dec 2026 20:07:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zh2UoCqU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 130511F00A11;
	Thu, 10 Dec 2026 20:07:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933245;
	bh=+8o2DuO7lxWtvhD5zdW7estioKW9VYZ/v7auBYzFrJM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Zh2UoCqUIh7UOqQAo5lKa3u7EhSL0zHOm6KLttlVsWI5+unRWeKgrCo0i2yaYb0LE
	 Tqco5I2uKyd8YD4d9JKbMgeMqaLnC+8T5cUp3kND7J8i5tB7NQHSZ/qoKRCpZXczBh
	 xnRrxnlvsFUekWI5EBOYOOIwK+B8ptaLRyNZNwzRYIfO6PWYElb0ejpHgmRvTHR/bQ
	 2egN+Qs/Xia98kRDl3Wr/T3GnzxXeoGkPu34mTLEshHrMhGOCJuLEk0h1PwcjjmweY
	 aZA0szdeJjaMpSRkK6b23gUgpzN9QqoEn82PaMMpIJ2rhODD+nFJQqPe6rs/L9hve9
	 ZfXpQokPJ7HRw==
Date: Thu, 10 Dec 2026 20:07:23 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: James Burton <jamesburton@meta.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>, davem@davemloft.net,
	dhowells@redhat.com, jarkko@kernel.org,
	linux-crypto@vger.kernel.org, keyrings@vger.kernel.org
Subject: Re: [PATCH v2 1/1] crypto: af_alg: Require Read permission for keys
 used by hashes
Message-ID: <20261210200723.GD1623288@google.com>
References: <20261210160103.2981813-1-jamesburton@meta.com>
 <20261210160103.2981813-2-jamesburton@meta.com>
 <sashiko-outbox-261588@kernel.org>
 <20261210184259.GB1623288@google.com>
 <20261210194311.661e55a42425@meta.com>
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
In-Reply-To: <20261210194311.661e55a42425@meta.com>

On Thu, Dec 10, 2026 at 11:47:52AM -0800, James Burton wrote:
> Thanks for the 2019 pointer; this is the same hole, found again from
> the outside, with a reproducer this time.
> 
> Agreed. A logon key carries no usage restriction, so any algorithm the
> caller names can use it, and the hash-socket rule in v2 was aimed at
> the wrong layer. I am dropping it. The practical exposure is on the
> LTS branches, where ghash is still a shash and there is no allowlist:
> a Search-only user or logon key gives its 16 bytes back directly.
> 
> Unless you or Herbert would rather do it, I will prepare the
> af_alg_restrict backport, 6.12.y first, then 6.6.y and 6.1.y where it
> applies. I will test it in the same guests and send it to stable
> citing 2f204fe718f5 ("crypto: af_alg - Add af_alg_restrict sysctl,
> defaulting to 1") and 68554337b4aa ("crypto: af_alg - Stop after
> finding name in allowlist").
> 
> Would you prefer a narrower stable-only change instead of the full
> sysctl and allowlist? If so, I will do that.

As opposed to a stable-only denylist, I guess?  That is not going to
work well, as there are way too many weird algorithm names that can be
requested (including many that you likely haven't considered).  I think
it should be the full sysctl and allowlist.

There have been a few commits that added things to the allowlist,
though, so we should make sure to include all of those.  One is also
currently queued up in cryptodev/master and not yet reached mainline,
and we should wait for that first (it should have been sent to mainline
earlier as a fix).

- Eric
