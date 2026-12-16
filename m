Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461506;
	b=c9pRU0tZYDKxCXvs04bI+UWJ/RvbFre/X6UaqWBZPAXl/EuRHKdun+/QfCRG/MH2ukU5
	 D9XX8nquUlh2BwOtK7MKkezLYIGKa6LzPMpno6ErIFrtuiaJeu2UIWMPWfaAlpfr/6B17
	 KfpJIprmv1VGXebjmKYr8FLbAOWLnJZBrR+ffGF4Lqn6+tvZlnNLiWNZohB1NJtuvCR8C
	 coku4l/tShuGWbR2bob5AdiWxSHzAGW4OMIdz7F6XXz+WjMJRbXZCnsAX3QQNFQpo6xEU
	 a2RGmVBVUKs5tbTb5gDapWmstn/SwXtNxn1hpNbATQL2k+DwsS9CmLSSxIzQBTybk5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461506;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EC2GB1f106BfADBGx/xIrVKFfrOK4G7KxCymjWHQEkc=;
	b=NlLC1rL3nQXxGz/vglgq8muD3oNC9ilHChb8cVOVn4AAI7cU+NgyMkfZMr90uDXMN961
	 qE5hso3HVEEP5whwRHjzBc38CVCsX4JuaBYtLN0IFu8LL4sZKBsMn4T1kfROsWVkI3L40
	 bzN/+w+VkLBtgyXtXKDq/K51/1r2lETJUI0W9QZ2HRUJMJxewvgnX9ruP7zqQxEhYwfDU
	 mLIfjEzzIJfOswE81UR3jgKBdjE9IBFiBosy6oCLmnbJhUF1VtyqLJMuCaXj69VEeVQoF
	 hWcYQYDe8FSPcpbBQXIoFMCZ9yg0NxYGucZsxWfGTJHLckk1vW4NRVgFlEEK77u2LHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYaJUwSA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 78739606A321;
	Wed, 16 Dec 2026 22:51:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYaJUwSA
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 8E4481F00936;
	Wed, 16 Dec 2026 22:51:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797461506;
	bh=EC2GB1f106BfADBGx/xIrVKFfrOK4G7KxCymjWHQEkc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eYaJUwSABZkNo75wjBZ3VZljpFRTyZXGb1RtxhtS70HK4s659beyoVK+iMP1tYxsx
	 mQtnSwGIPBlT/yMOCgFUNMZy1ohK9oT1JJxHphCTlyI8r6Bi0D/96KzIle3ADru2Cy
	 k6X/3YeSczlZSh5NWjRmhTI3etDQxuyTh8oP0UA3lxHKT7lFhYifzy9/lwvxkaP7Bv
	 zIjkrUGEqIBMPfKcryYsq02nKZzzhuu3skZ6XTGC0CW76q6STJcdfU0VBHsC/45tZK
	 gPhiGJYRlsyMYXFOuEUDVNRuhM9E/E7hMT6jJ1K5hZf0Gn/WmVp5y8H+VbOXjgdGLn
	 kcjU0kTToUW7w==
Date: Thu, 17 Dec 2026 00:51:42 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: keyrings@vger.kernel.org, linux-crypto@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	Ahmad Fatoum <a.fatoum@pengutronix.de>,
	Ard Biesheuvel <ardb@kernel.org>, David Gstir <david@sigma-star.at>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Jonathan Corbet <corbet@lwn.net>,
	Kees Cook <kees@kernel.org>, Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	sigma star Kernel Team <upstream+dcp@sigma-star.at>,
	Sumit Garg <sumit.garg@kernel.org>
Subject: Re: [PATCH v3 15/37] tpm2-sessions: Reject mismatched response
 session attributes
Message-ID: <ayMV_gkD8ctYjSHF@kernel.org>
References: <20261216210111.2704474-1-jarkko@kernel.org>
 <20261216210111.2704474-16-jarkko@kernel.org>
 <sashiko-outbox-273978@kernel.org>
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
In-Reply-To: <sashiko-outbox-273978@kernel.org>

On Wed, Dec 16, 2026 at 09:40:36PM +0000, sashiko-bot@kernel.org wrote:
>   Fixes: 1085b8276bb4 ("tpm: Add the rest of the session HMAC API")

Added.

Br, Jarkko
