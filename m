Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797753794;
	b=uv/D1430tIyM73ueXR+uBVIOEky1Jg75CjTIvLnWxbHEkMYDcxQ8zem/stlde02llMnG
	 M7+50cgnp5HpZ+KLbvmdQ9Y+HM/3LJX3tpzYLo4bPkYzUnzSyqwLm3+ZiiBLujvDLx0Zm
	 wLGazWiqeBAUyVVtlXVZMyhEmAXmjNdV2pG/xzpXVNTaU4LEK/RZy6EeAqX6l2TK3zp+s
	 BVEdLs83RLRl1aS+BpTdLktZybpEWX0a08Euxo0koMVQyG/BS8aPLSBS70S0dapiOkpbv
	 2cur8IzmqzEPzlj1Q4e6GnDfB2+wuNTDmdD5ZCJOQOGwqBYUVxK4PdT34l2oS8ZrH8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797753794;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=QO5bCkE0ikdQIdlTsFqftz0LPwjfu9Gjk9FpvdIx874=;
	b=etwyNbnolcsMmqKt2qo4nVGgz8b7zM7tLJN4MQNBpIse+bHOcLZ2g8BQQSucQs3gzYrD
	 HMiAijLnYXYNnx0k4/3976zuyqq78JtvIm9te7kb7bfZrim4zhyUry73GOh0OLxF/irkX
	 yYb4Ubugjo3beyRA18kMDRN41NlOE7XFgtXg43PqUl+JiSZ/AP4tBbdloAnYt+LFmR6oQ
	 4pUoW2UWZcIPYjVNBjsFG7Yrg5brkWgfpvc2Qg8bTRzOxpG8Tk06JaJ96Ny/GklYOlOd/
	 xzScoCKqvp8kt83bJJnuqSGp3+z8lUoByipcyTpKmhAtkjatXnihmSG3n+XDmatsqsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QAUcSo6r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id AEB7A606A31A;
	Sun, 20 Dec 2026 08:03:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QAUcSo6r
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C0F3A1F000D9;
	Sun, 20 Dec 2026 08:03:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797753794;
	bh=QO5bCkE0ikdQIdlTsFqftz0LPwjfu9Gjk9FpvdIx874=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QAUcSo6rQajMyxa+VGJCk46T9ETu0/hCGhHbmD1INK6W2WIptXwxuVsvLB2qAU8WR
	 i08J6DMk+ViYUSpQje/TzSsOiNq6AUUZ089ij3Kzj3NP0V6rld79N5DqWlkhtohL9W
	 Ji8WPn5gZiiptCMBOaQr/Iv1ljmRE9FZryV2X63AuIKR4cHvacjv+bUocpEFCPNqHT
	 U3QuSwT2pvLtVNoSFs02iNRmTGCBzq2da/s+ud7rYLXM70JJwWxoHlQlAQccfXtNPt
	 SAenz4knAkNXpgXk1tpHY8/NABXb1Ph6c1Msqz0NXyJdrhuE/OLsDhUa+bjR3+yxzw
	 6645dGw5n59nA==
Date: Sun, 20 Dec 2026 10:03:10 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: linux-crypto@vger.kernel.org, linux-hardening@vger.kernel.org,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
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
Subject: Re: [PATCH v2 21/25] tpm2-sessions: Trim away the out-of-date
 documentation
Message-ID: <ayeLvt7VF4gAa7Ky@kernel.org>
References: <20261220023749.2382873-1-jarkko@kernel.org>
 <20261220023749.2382873-22-jarkko@kernel.org>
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
In-Reply-To: <20261220023749.2382873-22-jarkko@kernel.org>

On Sun, Dec 20, 2026 at 04:37:44AM +0200, Jarkko Sakkinen wrote:
> From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
> 
> Trim away the out-of-date documentation. It'll be replaced with up to date
> documentation.
> 
> Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

Out of band patch that I forgot to drop. Nothing to do with this and
meant as fixup to fold to another patch in TPMKey patch set.

Will be dropped, has an implicit NAK, and can be safely ignored.

Br, Jarkko
