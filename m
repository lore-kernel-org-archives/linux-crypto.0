Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797736434;
	b=Hd4iN7q8P6OFk9YVMFUW5c+J76uoDOq9LVSOJbL/Ji69nwtzoqNtAFlx0NTffMPHKXYN
	 yOAqo6QurQjUkJvhkUmHcUH7Sqahq9/yWnKTLohxSLjXyu0/k/d47ktOCc0TB+aTrPkZ/
	 wZZsjL7YkNhKNuq1n3Y7rG8fqvEDaW5wRMA3bo6iA3QYh3nyxEFfXGwOLGy2wz+H5BDHy
	 1HtL01n3EhdQn4yMsrCVrJXb2jpvfG3hY34dKtZkjj+PvMEyWphvTuFgkOCgtHqAPKrdO
	 qF0UczvXzPN9fwhD+D3aX3pG/591hh6XXsicxa8u5rXBjKE4wT/f7MTJpqZglAOCdIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797736434;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Un0stfPYpd0orDOw4zNXvrYrX8jVEn3YudMPh8FQFJw=;
	b=ZD+zy2iikvMCVuvO6bg0ZXZntxwbbPVNHlTexV6Kq7ufdOHdY0YDUMLxxDxStT3HxCTF
	 3fL8/kPe+KQ+CME3yj7cUBNx9jNLCmGb9aiQWJYKMU5HUAIEj2fsTjXRhhfabKKWb9wTl
	 g+tQDTa6oesNaqckmBT/hBEiRI6SJP/IDnMjGq+Hi5bYi71JfmpF/rRJwNDHuC8vPvQQ2
	 m7OJh/TYh1LK7kzWQEpFkSfdxkfVv2diVajAlBj85WrU91rf33IO1h/IjJwXkYbq+r1BE
	 zK+CpkDSfgI4Gss+JhSdL4smiZ4oCszpsyboHB6DsxcsgSnnPVAUu/Es4atz+MxDIYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nmbc7l2x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 506C5606A31A;
	Sun, 20 Dec 2026 03:13:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nmbc7l2x
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 66BD21F000D9;
	Sun, 20 Dec 2026 03:13:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797736433;
	bh=Un0stfPYpd0orDOw4zNXvrYrX8jVEn3YudMPh8FQFJw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Nmbc7l2x/2lwq+x5ycqk4SguPe+xESglkUL8mzzsXrBgQ+UtVJOhWyyCw0hCLbh0H
	 gUFV0wB4S2cxZ6AODlA5c/zYVxY/9ZSd1CswBhvZFSEUyCnUO4/76H2aeMZIJnelc0
	 TTldrdqvb0N3ZJC/oejHd0q61j5vWBMH85a2FipKbCNOg6hXkemZCXcOx7iWqkrHSO
	 e24EA21yszJyi+yrbMyOwp+xpdsakAFF/5GQTMSWIEqcA160aeAq/sRz5KZvm8FzCN
	 OyLlPeqblrOYEqw9tGdD9wxMDS/mhzxv1YEgRkCA6btjX1gxlpwSgWkAFSH9v8hOJP
	 lgGfmi4p2qSNQ==
Date: Sun, 20 Dec 2026 05:13:50 +0200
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
	Stefan Berger <stefanb@linux.vnet.ibm.com>
Subject: Re: [PATCH v2 00/25] tpm: Refurbish tpm_transmit_cmd()
Message-ID: <aydH7m7mDJB3tE1J@kernel.org>
References: <20261220023749.2382873-1-jarkko@kernel.org>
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
In-Reply-To: <20261220023749.2382873-1-jarkko@kernel.org>

On Sun, Dec 20, 2026 at 04:37:23AM +0200, Jarkko Sakkinen wrote:
> ...

I'll address all the remaining Sashiko issues quickly.

1. Should tpm2_read_public() be declared inside the CONFIG_TCG_TPM2_HMAC
   block with a matching static inline stub?

Yes.

2. Is the commit message in "tpm2-sessions: Drop TPM2_NAME_SIZE"
   accurate about updating struct tpm2_auth?

No.

This version is good to go.

Br, Jarkko

