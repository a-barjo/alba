import { useState, useEffect } from "react";

interface User {
	id: number;
	name: string;
}

const UserCard: React.FC<User> = ({ id, name }) => {
	const [loaded, setLoaded] = useState(false);

	useEffect(() => {
		fetch(`/api/users/${id}`).then(r => r.json());
	}, [id]);

	return (<div className="card">UserCard</div>);
};
