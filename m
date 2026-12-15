Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797362788;
	b=oGFb1vlcXW5KOXGoP0laxqtIb9tI+IE/+6vF+o3XNVieEqzjSClo/7Kn71KJGcw5Vu05
	 0Ovp4X3s16mthOY1le+IlIFyI5jDwovZkv2AZCdlF5zpriaT2XMU3w6GjkKCDo1v9oGPp
	 4D+1U637wgTOeFVTHgt4awWBFeuw6Zu2HOTAfe0sENkYJKhsETOW2qlmzxM2Xxrlb7jDK
	 J9RCc7RXTWR+1pWUPUWCxE2zOvv4b8dB2/z/teI4itW4Aq0sMBpe983zOoGTgFuWifNmo
	 DuV7SS+i3FyAveuCWFlkEsapa4YeHurdvLUttmUvYMHRWPdgxfG24Enc0I1kzMYPPBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362788;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=csGarvIfQkjqhEDDC+/Kf+8lR3MaKVNzC8E3qcEuT8Q=;
	b=n6W8WFtbfWPsDbJtkCWqZXRcpwrb4UxkUmJzZtPdf6VqYBXx1HjwhhDo0QNpHVfJ4sAw
	 briQqHgP/S5ch+5vK7yiyCSfDDfj8jDoUeoGhHGq4mFl5lxMx9mVwqzUo2ItGo4CDvzhc
	 UxLmycnRzWDlrMGqFymNQf5kBbnHycuHn8vILT/JbMYF2ci7Dsi2lAv7VENm6zll5vZUf
	 tlOpwgrCpCGzhzW2o30r+J5uUdKFhUoMoH+sCiHQXnKQkopZu68vnkRS8OvUMZYY5/JWV
	 Wono667YlqH9zVDasFKTM4weTjkDSX5FpTRooOS13bfRVhm4i5Fse43Eo2hDnhGPaZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYvObiHY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2746C606A31D
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 19:26:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYvObiHY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFF821F01565
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 19:26:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797362787;
	bh=csGarvIfQkjqhEDDC+/Kf+8lR3MaKVNzC8E3qcEuT8Q=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=eYvObiHYb99K25jTKgYnPzARDouuuiA1CnSXcilqBIO2lTmKWsJU+JrvdRD3hsVB0
	 9B+ZGnV0hZAPldXgXf+g4D+SO9Vpx1PCiztsDcbJrzXBZwNH9sGkYx/j21MWpy0KBJ
	 AbF4sTdBDX4W0ujkP+8Ne5bpDSWyQbvnLq+5pYgvFYtqkg/J17CcZiI5RqoG22482R
	 HASLYfxg5rEk7QNNl2XUFZPq3b7nqVam14C5n0K6BcHZWHfKuwh20wzZqbjh58GSLL
	 v0fsB4q+LzGNs+gSg3DtgmfFffqOVZRG5y2e2Uf/CDCFJHrSrihg8lbNcfHnG1r04q
	 tTRpvDcljYF0Q==
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c530a7692bcso172335466b.2
        for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 11:26:27 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFGr8OtaMjNw6jwlYfDDKqmDgbL+eFbUU7ECLGpUlkmhYjO+K8Cdmi9OHJtF3pp9XAz9n/SCRF+pvrMAAs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsRV1Ea/cdK8TiO72HWEMkg7hAEk0uOQcB1LGIbfNS7pKFY8oi
	MPc+RhmV4I/zY4xZebrSlEJLC1hMTyMYBqpvUPltwzkcC9RsWElc5KyZQyVeu1IC8eC0VkbP7HY
	gKh5xiCxbnbeABcaTpmWLHvok/OApdJo=
X-Received: by 2002:a17:907:8e98:b0:c56:61d6:f8ab with SMTP id
 a640c23a62f3a-c566e5ba2c3mr46753566b.43.1797362786763; Tue, 15 Dec 2026
 11:26:26 -0800 (PST)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
In-Reply-To: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 15 Dec 2026 11:26:13 -0800
X-Gmail-Original-Message-ID: <CAO9r8zP77ff9HRTCQw=n-Va=VhVK+2HsMGA=ZZ8-MeWN-tvsFw@mail.gmail.com>
X-Gm-Features: Aa3M54pXb5C0vMde7S0vzFoTkZFw6bh4_SbvpQ4JQrYfcIEKEiaGY00a7VrtbW4
Message-ID: <CAO9r8zP77ff9HRTCQw=n-Va=VhVK+2HsMGA=ZZ8-MeWN-tvsFw@mail.gmail.com>
Subject: Re: [PATCH v7 00/10] Batched zswap_store() framework with compression batching
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 12:42=E2=80=AFAM Kanchana P. Sridhar
<kanchanapsridhar2026@gmail.com> wrote:
>
>
> v7: Batched zswap_store() framework with compression batching
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

In case it wasn't clear, my NACK still stands, and will remain
standing until the feedback I have given in previous versions is
properly addressed. Sending a new version after a NACK without a
response or any attempt to actually address it is.. a choice.
