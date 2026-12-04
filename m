Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382205;
	b=FXbnqO4LttmjH1OwOBs3CgrmGSRXFN5CsOF3qBXzoSjGB0qMsMDPSiAthubJJI7fd23N
	 dIkWm2MrRKD3fiQJ/aU/DhG+sxR1gHkQv/mB506XbqdBVlzgMx0DbM67tfjzYl9MgQhyG
	 plE56YD1rqk6pCCBiK/2D8s006jlku3lzStbGG9H5FicTeTdpxjSn8GsZ4V2/qpIq0q/v
	 GWIAtRjeG7IRq5TPhqDpoXkxtEBEp7BbFDMX19sGOafjqewCTWahXaVoI/eXtHIo5rlTf
	 tYD+UkNb0XjBDlu4Ayjgd+PP8Drric1m+OlobxcTVxt4rn89/umhYzgAAsj/jTj1jJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382205;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=LuJx/2NpMGB9uKTlw7l/fZSqS+cc6skppK65VElra9k=;
	b=R6YNVDHQ8AQ9NFP82sS1yUDsnJXDY7OTCGTIUYXYVkSVCVwA/rWDaZnlCgeKebAKCfq+
	 Md/AKNDGVGn9dvT2kkZ/HwN/alo1BJ+/Q5kIQmnJE3/AVmAFz3UWngMV0c8J15b4BtIgY
	 MQ5eMcyBDymAjeswVFp0q8uuv8N8xGx7dl5NOB4w1eGnMAy1fe80UoJEVJt78rjF69j4x
	 cBElmX3tV4aqUF1ReAZ5oZBYWi0uNWTpdvzT1Lr7lzxh1FS31uxf8qa3ffXLAG5G7e8sA
	 YkGWs0YTQhQsaJiedRhzkYeIT74imw6jP+ISXxSoBE4S7kwIKM3zVxZC3+O2vYB2WLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uz9oXpe9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B24DB606A322;
	Fri,  4 Dec 2026 11:03:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uz9oXpe9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55EB21F00897;
	Fri,  4 Dec 2026 11:03:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796382205;
	bh=LuJx/2NpMGB9uKTlw7l/fZSqS+cc6skppK65VElra9k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Uz9oXpe9m4Rpk9tFO2hZsGYDECqprXwzX0cI+9cyreQUK+FzCDc8aMjOPDkl7rBnf
	 vzNfp2wrBWwbF6JodQE6dcSzuwtBMROaCA8NS1ImKBE7SOX1T9TkunXMD9TfrpmZXk
	 VBa7fbEpFGrUmBtNz+sL0r+i6LwBt2hVUnDpSp0/OethqTA/LYrU431E9i2jijtYQt
	 sN4hJ92DvNeLCRaEAdbNmYh2lpgTOam/7A0vC6p41Kj8j/vhtKWiy2eB3jjs5lVg8s
	 CrYzqzOLh0L96Y/QUx+B2/6Q+W2yzngoIt22eu/m7P+ziLbik0hFEJ4mmdqyY/GVw+
	 2MK367sPAbrag==
Message-ID: <sashiko-outbox-249653@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 8/9] dt-bindings: beagle: Add BeagleConnect Freedom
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
Cc: linux-crypto@vger.kernel.org, devicetree@vger.kernel.org, "Conor Dooley" <conor.dooley@microchip.com>
In-Reply-To: <20261204-gb-uart-transport-v6-8-668b333ae71d@beagleboard.org>
References: <20261204-gb-uart-transport-v6-0-668b333ae71d@beagleboard.org>
 <20261204-gb-uart-transport-v6-8-668b333ae71d@beagleboard.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 11:03:24 +0000
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dt-bindings: beagle: compatible const conflicts with
  usb-device.yaml
- [Low] dt-bindings: beagle: DTS examples use 2-space indent failing
  dt-check-style
- [Low] MAINTAINERS: GREYBUS UART NODE DRIVERS inserted out of
  alphabetical order
--

commit 76ce4df61efd4b21a03c06632bb8b1061c956084
Author: Ayush Singh <ayush@beagleboard.org>

dt-bindings: beagle: Add BeagleConnect Freedom

This commit adds a devicetree binding schema for the BeagleBoard.org
BeagleConnect Freedom board and creates a MAINTAINERS entry for it.

> diff --git a/Documentation/devicetree/bindings/beagle/beagle,beagleconnec=
t-freedom.yaml b/Documentation/devicetree/bindings/beagle/beagle,beagleconn=
ect-freedom.yaml
> new file mode 100644
> index 0000000000000..81dfdace33e25
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/beagle/beagle,beagleconnect-freed=
om.yaml
> @@ -0,0 +1,62 @@

[ ... ]

> +description:
> +  The BeagleBoard.org BeagleConnect Freedom board connected over USB, UA=
RT, SPI or I2C.

[ ... ]

> +properties:
> +  compatible:
> +    const: beagle,beagleconnect-freedom

[ ... ]

> +allOf:
> +  - if:
> +      required:
> +        - reg
> +    then:
> +      $ref: /schemas/spi/spi-peripheral-props.yaml#
> +    else:
> +      $ref: /schemas/serial/serial-peripheral-props.yaml#
> +
> +      properties:
> +        current-speed:
> +          default: 115200
> +
> +unevaluatedProperties: false

[Severity: Medium]
Can a USB-attached BeagleConnect Freedom node pass dtbs_check with this
schema?

Hardwired USB child nodes carry a port reg property, so usb-hcd.yaml and
usb-hub.yaml validate them against usb-device.yaml, which requires a
usbVID,PID compatible.  That conflicts with the single const compatible
here, so no USB child node can satisfy both schemas.

The allOf block also omits /schemas/usb/usb-device.yaml#, so
unevaluatedProperties: false rejects USB properties such as #address-cells,
#size-cells, and interface subnodes.  Either allow a usbVID,PID compatible
and reference usb-device.yaml, or remove USB from the docs and commit text.

> +
> +examples:
> +  - |
> +    serial {
> +      mcu {
> +        compatible =3D "beagle,beagleconnect-freedom";
> +        vbat-supply =3D <&vbat>;
> +      };
> +    };
> +
> +  - |
> +    spi {
> +      #address-cells =3D <1>;
> +      #size-cells =3D <0>;
> +
> +      mcu@0 {
> +        compatible =3D "beagle,beagleconnect-freedom";
> +        reg =3D <0>;
> +        spi-max-frequency =3D <1000000>;
> +        vbat-supply =3D <&vbat>;
> +      };
> +    };

[Severity: Low]
Both DTS examples use 2-space indentation per nesting level instead of
4 spaces, which fails scripts/dtc/dt-check-style in strict mode
(indent-unit-strict).

> diff --git a/MAINTAINERS b/MAINTAINERS
> index a5399350a59e4..9e6ae43ee311e 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -11696,6 +11696,12 @@ L:	greybus-dev@lists.linaro.org (moderated for n=
on-subscribers)
>  S:	Maintained
>  F:	drivers/greybus/gb_softsvc.rs
> =20
> +GREYBUS UART NODE DRIVERS
> +M:	Ayush Singh <ayush@beagleboard.org>
> +L:	greybus-dev@lists.linaro.org (moderated for non-subscribers)
> +S:	Maintained
> +F:	Documentation/devicetree/bindings/beagle/beagle,beagleconnect-freedom=
.yaml
> +
>  GREYBUS SUBSYSTEM
>  M:	Johan Hovold <johan@kernel.org>
>  M:	Alex Elder <elder@kernel.org>

[Severity: Low]
This new entry is out of alphabetical order: it is placed before
GREYBUS SUBSYSTEM instead of between GREYBUS SUBSYSTEM and
GREYBUS UART PROTOCOLS DRIVERS.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-gb-uart-tr=
ansport-v6-0-668b333ae71d@beagleboard.org?part=3D8
