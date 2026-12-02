Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796177721;
	b=5py/oXi4o4P+exBUAzhBUNwKWN2ZF9BFiWLPai+xdI7SOTiu74WUYgnCFFRCSdqIFn9A
	 FTohJiskVIS8Hu0LZ0scCwpDBCiRlYxt2fyPHA4Mx2anBhCn2jXCf+oMhTBMDD7KjJYYj
	 CSr5B01tQ4rAEKHpczE/1c5sQ5MlcPfBFeTgKoEp6blYseWUa7YioNVTqfm/AJEFGLCiP
	 Cha9fIxMiPg53Vhd7RYWcdlTlPI3fhxbv9RWARZto6cRML4DDLDiJXFkLESn/ZtAB4TuI
	 SPNPm7lhi5XHgQR++27W8yA8PMNTWIUcXyhg/INQlXDSHQJfWnsRjZhPSdH3gMWnzBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796177721;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=U5OjuwmSOZN9BYfL+8WEMkxyXinBODNAArFaIxtFpRU=;
	b=v/pJ0rMWLCWa6gpLwq1R1hs/x4XSRJgi72/vIC27x11Vi6Nby1jOVCbf1NmoXX8WVJoP
	 zCk4OeCrk9gFuFGgjQdL652kG8ulQu/K2+xx4iKh5HpQX21YFaltdI+Of2xTX60lwKz9N
	 /PNuMPNbZVURqq7FN5kAwOsXcjTkx0j3wRsCysVjMaaNTW+2jlWbJ5fHJjmg0atEt8+cm
	 9Lg0H8EZBtCsqx23mb3t+s8ZRRnq2TPLlQGK7RhXWmHGGxaQ+WUVNkr9Es8+GormYa02E
	 S6Tqda16L/MtZ/rLXt5BuQsngkPxmO3TjS29b6tNiyK69MIvkagmjIUNRA3+12OYg7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GDPyO0IP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 320EA606A322
	for <linux-crypto@vger.kernel.org>; Wed,  2 Dec 2026 02:15:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GDPyO0IP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4A271F00893;
	Wed,  2 Dec 2026 02:15:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796177721;
	bh=U5OjuwmSOZN9BYfL+8WEMkxyXinBODNAArFaIxtFpRU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GDPyO0IPphd9JLv2xoC6xjyqGaQscNlNOxCH3q5EhtgebpwozdONhawhbXjjPX40H
	 JH7FO+eS8PcuLpz8xzgZFEFQhXwtVVYsOR+tObk9WweYA8+n3xkZxZ3SI7IZsT7IWH
	 sPBXNWROTKxc9RoQ2EAC87jKEMoxc046EAPYIzTQ5tKBtgnz9oiFXAPeAXIwxaIGdS
	 q3wYMn6F0D1gknic0VDymL4SB5A3uJ1UU5k1784DI/vdsqe4Vj3IAeDZ9s7e1NquHd
	 floMFv1YIQv9SUBPPbfN4t3lf05m8LLzSlIleDox3Ukjw68wM2hdP9cdj9ZWx7Qo41
	 qxOXE8a34VUUQ==
Date: Wed, 2 Dec 2026 02:15:19 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: Laveesh Bansal <laveeshb@laveeshbansal.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>, linux-crypto@vger.kernel.org
Subject: Re: [PATCH] crypto: adiantum - Use the AES library
Message-ID: <20261202021519.GA2427638@google.com>
References: <20261125032407.126634-1-ebiggers@kernel.org>
 <20261201162854.2416-1-laveeshb@laveeshbansal.com>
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
In-Reply-To: <20261201162854.2416-1-laveeshb@laveeshbansal.com>

On Tue, Dec 01, 2026 at 08:28:54AM -0800, Laveesh Bansal wrote:
> Hi Eric
> 
> This line at the end of adiantum.c is no longer needed as your patch
> removed all the crypto_cipher_*() calls.
> 
> 	MODULE_IMPORT_NS("CRYPTO_INTERNAL");
> 
> Thanks
> Laveesh

Sure, it's just hard to keep track of what needs CRYPTO_INTERNAL and
what doesn't.  It's removed in your patch anyway, so I don't think a new
version of this one is needed.  Thanks,

- Eric
