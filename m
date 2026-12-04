Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380983;
	b=XcwzJWmf0O4omwRK0Q23UZshIve4cM7A7+f/OWnMQokqEXlwWV/Ly2polhOn+HT1SVp5
	 bav5FdaJgnia0fbxg8l77jg6x8BerJW3EkabQjVoNu9MlDsHb8AJAWuFdjSRZ59o4TtcC
	 jLHG+HavdcoM9wwLR8FycTnj00/C3qt29rHlxR3ANTM6O6XjVHeLBx5Gp/zegN0VmWaPj
	 RTiek+v/NgkduUAEKgzcleYkuCKVoDPiSgwJC+Zq0sEleP1wOaR9wsApEAG2m3kusayRn
	 700V+0KN/FH5Wa5nrNZOkUKrrVrC6ONN9Jd1bvjYQt3fJOkCs14sbUw3mr/5Xf1rxgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380983;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=crLy9kklvVjM2NM2scwjLvFX2VapGj1QqYa3GFY9QL0=;
	b=uRaTnAZxI2v8uiOOYOQSqd5EeRieKqTGCg7GoCLXnrqBaDEuTbhiUZc9z9UxnvGD44KQ
	 Ei9a03Sn+JPIEhzTEuTZ3AGEgr7wlyl94qIunWFiL1+ogFMwioxvagzaSbbUYJ+zEqV6o
	 Fx8w29xLftgQkwIVLpUkW4Qcf5gqNwcBOxD9WzWZ1K6KTutv/RitiQ2EPcEKx3MUedlzW
	 L/Y6nB23bUI3AnXw5qWc+kwGLqjRST4tmzEdAQS3dl/hUF5RWcuX/5ESeu9n5fawuuPY2
	 5aX4kMLLz58KvXId/XvH0rfQJYGk/mVSfsuJ/8SbPt+Xh6aq5M363faPrlnSvMMzDaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mp80yEva;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 211FC606A322;
	Fri,  4 Dec 2026 10:43:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mp80yEva
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91E421F000CE;
	Fri,  4 Dec 2026 10:43:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796380982;
	bh=crLy9kklvVjM2NM2scwjLvFX2VapGj1QqYa3GFY9QL0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mp80yEva3aLlpH+1HF7i3LK85bQD7NyQN/ajkT8MSihBD9+0yxlTSBBh7zFM1W56D
	 +kinmlWHz9NB6VGKQL5TEgdcua9ay8aFyf1iaQ7EnUEdu5LqaG1zR1g6rl1eUy0vzF
	 woJn0W/m1VN+CipQoE8qw4FLYEg9vYiYoo53aCP5F5hHeCr6gaAzpoyNFVcvBnTl5f
	 1RUT8YOqE2hR0cihfRBrL7+zGTmfxVOR91K00SwIJrKbH8d5n9VCVooCQXd0aQWp1L
	 NemaXy4GKpeJLHg7KYwT26xDaRFd4y0DcPaBljgNei8Go5iMhcXXK/8w1qh+G0m7m0
	 NFlvYDKTTFO7g==
Message-ID: <sashiko-outbox-249618@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/9] greybus: svc: add gb_svc_flush()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ayush Singh" <ayush@beagleboard.org>, "Jason Kridner" <jkridner@beagleboard.org>, robertcnelson@gmail.com, "Johan
 Hovold" <johan@kernel.org>, "Alex Elder" <elder@kernel.org>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, "Miguel Ojeda" <ojeda@kernel.org>, "Boqun
 Feng" <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>, =?utf-8?b?Qmo=?=
 =?utf-8?b?w7ZybiBSb3kgQmFyb24=?= <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "Trevor
 Gross" <tmgross@umich.edu>, "Danilo Krummrich" <dakr@kernel.org>, "Daniel
 Almeida" <daniel.almeida@collabora.com>, "Tamir Duberstein" <tamird@kernel.org>, "Alexandre
 Courbot" <acourbot@nvidia.com>, =?utf-8?b?T251ciDDlnprYW4=?= <work@onurozkan.dev>, "Eric
 Biggers" <ebiggers@kernel.org>, "Ard Biesheuvel" <ardb@kernel.org>, "Ayush
 Singh" <ayush@beagleboard.com>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Liam R.
 Howlett" <liam@infradead.org>, "Uladzislau Rezki" <urezki@gmail.com>, "Markus
 Probst" <markus.probst@posteo.de>
Cc: linux-crypto@vger.kernel.org, devicetree@vger.kernel.org
In-Reply-To: <20261204-gb-uart-transport-v6-3-668b333ae71d@beagleboard.org>
References: <20261204-gb-uart-transport-v6-0-668b333ae71d@beagleboard.org>
 <20261204-gb-uart-transport-v6-3-668b333ae71d@beagleboard.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 10:43:01 +0000
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] greybus: svc: missing context and locking docs for
  gb_svc_flush()
--

commit f0997d0029f23e89e417667e5e53ee1cec1f50e6
Author: Ayush Singh <ayush@beagleboard.org>

greybus: svc: add gb_svc_flush()

This commit adds and exports gb_svc_flush() so host drivers acting as
their own SVC can wait for all received SVC requests to finish processing
by flushing svc->connection->wq and then svc->wq.

> diff --git a/drivers/greybus/svc.c b/drivers/greybus/svc.c
> index 490577731a190..788d95b4b87b8 100644
> --- a/drivers/greybus/svc.c
> +++ b/drivers/greybus/svc.c
> @@ -1381,6 +1381,20 @@ static void gb_svc_remove_modules(struct gb_svc *s=
vc)
>  	}
>  }
> =20
> +/**
> + * gb_svc_flush - wait for received SVC requests to be processed
> + * @svc: the SVC
> + *
> + * Requests pass through the connection workqueue on their way to svc->w=
q, so
> + * both have to be flushed, in this order.
> + */
> +void gb_svc_flush(struct gb_svc *svc)
> +{
> +	flush_workqueue(svc->connection->wq);
> +	flush_workqueue(svc->wq);
> +}
> +EXPORT_SYMBOL_GPL(gb_svc_flush);

[Severity: Low]
Should this kernel-doc document the calling context and locking constraints
for gb_svc_flush()?

Because it calls flush_workqueue(), it may sleep and requires process
context.  Draining svc->connection->wq and svc->wq also runs handlers that
invoke message_send and wait for SVC responses, so calling gb_svc_flush()
from those paths or while holding a lock taken by message_send deadlocks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-gb-uart-tr=
ansport-v6-0-668b333ae71d@beagleboard.org?part=3D3
