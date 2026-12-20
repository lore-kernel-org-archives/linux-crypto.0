Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730541;
	b=y4FxB+QGzX/ZF+NTNXEv2iogI06BKQzhO6t/L6ab8u7KXr1flM/Ru+5mW8ktyDzx5UCz
	 xVXy3p+zcmslB9Xt0HNQdiVGc/9QlW3VMj0SL5wouK4mgFJhIpJuaIwL7d5G40oL/whDH
	 ytygtDC54LDBSR2yL3Sr4W/JHVFGfNmGxX1kgsrBXvjZMipvba9U7aHzgoluCwe9ji4aW
	 owWQDUlq55PC3n8K8EvjpoBy1dN+yyYL+6he9vEGn9iazQn/2MaIE4sZpX5v0Y5N/T+dN
	 HctA8ZNeZ+xFGEnZJnsInmDNC9Ch+gQi3Ljev0TAGNpnigaLO8S5WjhoA1vTOHDexEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730541;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DshY1kUSvkKz0v6yp2jTL1bYTrisL/RWhku5IQ3lNFI=;
	b=NGMhiHD7XvHb2lV0MGWuPDS1ZtWXQjBvvMwISx4ltToBx5Yv4RlmijWiafjOpi0IkM+w
	 EpOlXLjSotY7eM96zCyaG0d7SNDy9nB4CpiQjo3/WQlbIseTkQHdSYPGenN14FV2zkBOD
	 XiSuvrG19O36Qo3tAMz7s5DOvE8NWxOe8OD3qroHK5+yBtxhJpEkIDiEey5x0fa3fNgK4
	 SprcrcS+LHddq7Oy4V/7TzHjKOW/7fZleFFSgOGxUb0iZd7IA05N8bd1dzwsJSNorKQ8I
	 fTtu6K5zaHBhbIMK6bjC+VCpwy/pc53OQNV7KSz6SA6Z/wvrXU42y+9uwGmp29FNcqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LFG4sla2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 58115606A32F;
	Sun, 20 Dec 2026 01:35:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LFG4sla2
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 8FE1C1F000D9;
	Sun, 20 Dec 2026 01:35:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797730541;
	bh=DshY1kUSvkKz0v6yp2jTL1bYTrisL/RWhku5IQ3lNFI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LFG4sla2wDKCYo4BWu3TVVhObFBuV0bZmyjiyhUsVGWCvIW+6q7iHk9tNq+Dzxd6/
	 3nNLc/+jwvLolvz+pL7bX58G3+FpP1lGYIrBRS3s52+0dZ+nbPrjcEhQl3Au+V8Iyk
	 BU3/Cfu8eKHCHQLIl14A5IopxHSM/1JBiE5VMzzV9BqqteFMs3EDCceK4SoVSuM3fb
	 TnEtmHDVX50Vttf+Qm0i0iC+9ZT90T7ko5NRvWinIaI3gzNhro8ID0txk5lUMK69Q9
	 m6KSybuS9hYfAQ15kDLJ8d+3CM/KKrbXacTiKDzu4rCJOBlMzaRUCF3al79xqqRhh7
	 9e+sAWZVLJOZQ==
Date: Sun, 20 Dec 2026 03:35:37 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: keyrings@vger.kernel.org, linux-crypto@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>,
	Jasob Gunthorpe <jason.gunthorpe@obsidianresearch.com>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Kees Cook <kees@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Stefan Berger <stefanb@linux.vnet.ibm.com>,
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
Subject: Re: [PATCH 15/25] tpm: Reuse a per-chip command buffer
Message-ID: <aycw6QfQu0Q87Qzt@kernel.org>
References: <20261220011037.1461168-1-jarkko@kernel.org>
 <20261220011037.1461168-16-jarkko@kernel.org>
 <sashiko-outbox-280006@kernel.org>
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
In-Reply-To: <sashiko-outbox-280006@kernel.org>

On Sun, Dec 20, 2026 at 01:27:23AM +0000, sashiko-bot@kernel.org wrote:
> > @@ -39,16 +41,15 @@ struct tpm_buf {
> >  	u8 flags;
> >  	u8 handles;
> >  	u16 length;
> > -	u16 capacity;
> > -	u8 data[];
> > +	u8 data[TPM_BUFSIZE - 2 * sizeof(u8) - sizeof(u16)];
> >  };
> 
> [Severity: Medium]
> Does removing capacity introduce unaligned 32-bit accesses on buf->data?

This was a bad idea, and I regretted immediately after sending the
patches. Revert will be made, and the issue will get in v2.

Other issues are of 'low' priority, so I'll just briefly state that they
will be addressed too.

Br, Jarkko
